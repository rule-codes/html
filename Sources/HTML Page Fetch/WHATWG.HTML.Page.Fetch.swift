#if Fetch && WhatwgUrl
    public import Byte
    public import HTML_Page
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import WHATWG_HTML
    import WHATWG_URL

    extension WHATWG.HTML.Page {
        public struct Fetch: Sendable {
            public let client: HTTP.Client

            public init(client: HTTP.Client) {
                self.client = client
            }
        }
    }

    extension WHATWG.HTML.Page.Fetch {
        public func page(at address: IETF.RFC.`3986`.URI) async throws(Error) -> WHATWG.HTML.Page {
            let response: IETF.RFC.`9110`.Message.Response<[Byte]>
            do throws(HTTP.Client.Error) {
                response = try await client.send(IETF.RFC.`9110`.Message.Request(method: .get, target: .resource(address)))
            } catch {
                throw .client(error)
            }
            guard response.status.isSuccessful else { throw .status(response.status.code) }
            return WHATWG.HTML.Page(String(decoding: (response.content ?? []).map(\.bitPattern), as: UTF8.self))
        }
    }

    extension WHATWG.HTML.Page.Fetch {
        public func crawl(
            from seeds: [IETF.RFC.`3986`.URI],
            admitting admit: @Sendable (IETF.RFC.`3986`.URI) -> Swift.Bool,
            visiting visit: @Sendable (IETF.RFC.`3986`.URI, IETF.RFC.`9110`.Message.Response<[Byte]>) async -> Void = { _, _ in }
        ) async -> Crawl {
            var crawl = Crawl()
            var seen: Swift.Set<Swift.String> = []
            var queue: [IETF.RFC.`3986`.URI] = []
            var next = 0
            func enqueue(_ address: IETF.RFC.`3986`.URI) {
                guard seen.insert(address.value).inserted else { return }
                if admit(address) { queue.append(address) } else { crawl.refused.append(address) }
            }
            for seed in seeds { enqueue(seed) }
            while next < queue.count {
                let address = queue[next]
                next += 1
                let response: IETF.RFC.`9110`.Message.Response<[Byte]>
                do throws(HTTP.Client.Error) {
                    response = try await client.send(IETF.RFC.`9110`.Message.Request(method: .get, target: .resource(address)))
                } catch {
                    crawl.failed.append(address)
                    continue
                }
                crawl.fetched.append(address)
                await visit(address, response)
                for found in Self.addresses(in: response, at: address) { enqueue(found) }
            }
            return crawl
        }
    }

    extension WHATWG.HTML.Page.Fetch {
        public static func addresses(
            in response: IETF.RFC.`9110`.Message.Response<[Byte]>,
            at address: IETF.RFC.`3986`.URI
        ) -> [IETF.RFC.`3986`.URI] {
            var references: [WHATWG.URL.Reference] = []
            if (300..<400).contains(response.status.code) {
                references += response.headers[.location].map { WHATWG.URL.Reference($0.description) }
            }
            let type = response.headers[.contentType].first?.description.lowercased() ?? ""
            let text = Swift.String(decoding: (response.content ?? []).map(\.bitPattern), as: UTF8.self)
            if type.hasPrefix("text/html") {
                let page = WHATWG.HTML.Page(text)
                references += page.links.map(\.href) + page.anchors.map(\.href) + page.sources
                references += Self.styles(Self.unscripted(text))
            } else if type.hasPrefix("text/css") {
                references += Self.styles(text)
            }
            guard !references.isEmpty, let base = WHATWG.URL(parsing: address.value) else { return [] }
            var found: [IETF.RFC.`3986`.URI] = []
            for reference in references {
                guard let url = WHATWG.HTML.Page.resolved(reference, at: base) else { continue }
                var value = url.description
                if let mark = value.firstIndex(of: "#") { value = Swift.String(value[..<mark]) }
                do throws(IETF.RFC.`3986`.Error) {
                    found.append(try IETF.RFC.`3986`.URI(value))
                } catch {
                    continue
                }
            }
            return found
        }

        static func styles(_ text: Swift.String) -> [WHATWG.URL.Reference] {
            var found: [WHATWG.URL.Reference] = []
            let bytes = Swift.Array(text.utf8)
            var index = 0
            while index < bytes.count {
                if Self.starts(at: index, in: bytes), let end = Self.match("url(", in: bytes, at: index) {
                    var close = end
                    while close < bytes.count, bytes[close] != UInt8(ascii: ")") { close += 1 }
                    let inner = Swift.String(decoding: bytes[end..<close], as: UTF8.self)
                    let trimmed = Self.unquoted(inner)
                    if !trimmed.isEmpty, !trimmed.hasPrefix("data:") { found.append(WHATWG.URL.Reference(trimmed)) }
                    index = close
                } else if let end = Self.match("@import", in: bytes, at: index) {
                    var start = end
                    while start < bytes.count, bytes[start] == UInt8(ascii: " ") { start += 1 }
                    if start < bytes.count, bytes[start] == UInt8(ascii: "\"") || bytes[start] == UInt8(ascii: "'") {
                        let quote = bytes[start]
                        var close = start + 1
                        while close < bytes.count, bytes[close] != quote { close += 1 }
                        found.append(WHATWG.URL.Reference(Swift.String(decoding: bytes[(start + 1)..<close], as: UTF8.self)))
                        index = close
                    } else {
                        index = end
                    }
                } else {
                    index += 1
                }
            }
            return found
        }

        static func starts(at index: Swift.Int, in bytes: [UInt8]) -> Swift.Bool {
            guard index > 0 else { return true }
            let before = bytes[index - 1] | 0x20
            let letter = before >= UInt8(ascii: "a") && before <= UInt8(ascii: "z")
            let digit = bytes[index - 1] >= UInt8(ascii: "0") && bytes[index - 1] <= UInt8(ascii: "9")
            return !letter && !digit && ![UInt8(ascii: "_"), UInt8(ascii: "$"), UInt8(ascii: "."), UInt8(ascii: "-")].contains(bytes[index - 1])
        }

        static func unscripted(_ text: Swift.String) -> Swift.String {
            let bytes = Swift.Array(text.utf8)
            var kept: [UInt8] = []
            var index = 0
            while index < bytes.count {
                if Self.match("<script", in: bytes, at: index) != nil {
                    var close = index + 7
                    while close < bytes.count, Self.match("</script", in: bytes, at: close) == nil { close += 1 }
                    index = close + 8
                } else {
                    kept.append(bytes[index])
                    index += 1
                }
            }
            return Swift.String(decoding: kept, as: UTF8.self)
        }

        static func unquoted(_ text: Swift.String) -> Swift.String {
            let quotes: Swift.Set<Swift.Character> = ["\"", "'", " ", "\n", "\t"]
            return Swift.String(text.drop { quotes.contains($0) }.reversed().drop { quotes.contains($0) }.reversed())
        }

        static func match(_ word: Swift.String, in bytes: [UInt8], at index: Swift.Int) -> Swift.Int? {
            let word = Swift.Array(word.utf8)
            guard index + word.count <= bytes.count else { return nil }
            for offset in 0..<word.count where bytes[index + offset] | 0x20 != word[offset] | 0x20 { return nil }
            return index + word.count
        }
    }
#endif
