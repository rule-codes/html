#if Fetch
    public import Byte
    public import HTML
    public import HTML_Page
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    import WHATWG_HTML
    import WHATWG_URL

    extension HTML.Page {
        public struct Fetch: Sendable {
            public let client: HTTP.Client

            public init(client: HTTP.Client) {
                self.client = client
            }
        }
    }

    extension HTML.Page.Fetch {
        public func page(at address: IETF.RFC.`3986`.URI) async throws(Error) -> HTML.Page {
            let response: IETF.RFC.`9110`.Message.Response<[Byte]>
            do throws(HTTP.Client.Error) {
                response = try await client.send(IETF.RFC.`9110`.Message.Request(method: .get, target: .resource(address)))
            } catch {
                throw .client(error)
            }
            guard response.status.isSuccessful else { throw .status(response.status.code) }
            return HTML.Page(String(decoding: (response.content ?? []).map(\.bitPattern), as: UTF8.self))
        }
    }

    extension HTML.Page.Fetch {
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

    extension HTML.Page.Fetch {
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
                let page = HTML.Page(text)
                references += page.links.map(\.href) + page.anchors.map(\.href) + page.sources
                references += Self.styles(Self.unscripted(text))
            } else if type.hasPrefix("text/css") {
                references += Self.styles(text)
            }
            guard !references.isEmpty, let base = WHATWG.URL(parsing: address.value) else { return [] }
            var found: [IETF.RFC.`3986`.URI] = []
            for reference in references {
                guard let url = HTML.Page.resolved(reference, at: base) else { continue }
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
            var rest = Swift.Array(text.utf8)[...]
            var previous: UInt8?
            while let byte = rest.first {
                if Self.starts(after: previous), let argument = Self.match("url(", in: rest) {
                    let inner = argument.prefix { $0 != UInt8(ascii: ")") }
                    let trimmed = Self.unquoted(Swift.String(decoding: inner, as: UTF8.self))
                    if !trimmed.isEmpty, !trimmed.hasPrefix("data:") { found.append(WHATWG.URL.Reference(trimmed)) }
                    previous = inner.last ?? UInt8(ascii: "(")
                    rest = argument.dropFirst(inner.count)
                } else if let argument = Self.match("@import", in: rest) {
                    var name = argument.drop { $0 == UInt8(ascii: " ") }
                    if let quote = name.popFirst(), quote == UInt8(ascii: "\"") || quote == UInt8(ascii: "'") {
                        let inner = name.prefix { $0 != quote }
                        found.append(WHATWG.URL.Reference(Swift.String(decoding: inner, as: UTF8.self)))
                        previous = inner.last ?? quote
                        rest = name.dropFirst(inner.count)
                    } else {
                        previous = UInt8(ascii: "t")
                        rest = argument
                    }
                } else {
                    previous = byte
                    rest = rest.dropFirst()
                }
            }
            return found
        }

        static func starts(after previous: UInt8?) -> Swift.Bool {
            guard let previous else { return true }
            let letter = previous | 0x20
            if letter >= UInt8(ascii: "a") && letter <= UInt8(ascii: "z") { return false }
            switch previous {
            case UInt8(ascii: "0")...UInt8(ascii: "9"), UInt8(ascii: "_"), UInt8(ascii: "$"), UInt8(ascii: "."), UInt8(ascii: "-"): return false
            default: return true
            }
        }

        static func unscripted(_ text: Swift.String) -> Swift.String {
            var rest = Swift.Array(text.utf8)[...]
            var kept: [UInt8] = []
            while let byte = rest.popFirst() {
                if byte == UInt8(ascii: "<"), var script = Self.match("script", in: rest) {
                    while !script.isEmpty, Self.match("</script", in: script) == nil { script = script.dropFirst() }
                    rest = script.dropFirst("</script".utf8.count)
                } else {
                    kept.append(byte)
                }
            }
            return Swift.String(decoding: kept, as: UTF8.self)
        }

        static func unquoted(_ text: Swift.String) -> Swift.String {
            let quotes: Swift.Set<Swift.Character> = ["\"", "'", " ", "\n", "\t"]
            return Swift.String(text.drop { quotes.contains($0) }.reversed().drop { quotes.contains($0) }.reversed())
        }

        static func match(_ word: Swift.String, in bytes: ArraySlice<UInt8>) -> ArraySlice<UInt8>? {
            var rest = bytes
            for letter in word.utf8 {
                guard let byte = rest.popFirst(), byte | 0x20 == letter | 0x20 else { return nil }
            }
            return rest
        }
    }
#endif
