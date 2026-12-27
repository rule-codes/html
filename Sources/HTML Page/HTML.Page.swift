#if WhatwgUrl || Fetch || Ledger
    public import HTML
    public import IETF_RFC_5646
    import Ordinal
    import Product_Macro
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    public import WHATWG_URL

    extension HTML {
        @Memberwise
        public struct Page: Sendable, Hashable {
            public var title: String?
            public var meta: [String: String] = [:]
            public var links: [Link] = []
            public var anchors: [Anchor] = []
            public var sources: [WHATWG.URL.Reference] = []
            public var data: [String] = []
            public var scripts: [Script] = []
            public var text: String = ""
            public var language: IETF.RFC.`5646`.Tag? = nil
            public var headings: [Int] = []
            public var loaded: [WHATWG.URL.Reference] = []
            public var blocks: [String] = []
            public var markup: [String] = []
        }
    }

    extension HTML.Page {
        public init(_ html: String) {
            self.init()
            var plain: [UInt8] = []
            var open: (href: String, start: Int)?
            var inside: (tag: WHATWG.HTML.Token.Tag, depth: Int, body: String)?
            var main = Main()
            var preformatted = Preformatted()
            var tokens = WHATWG.HTML.Tokenizer(html)
            while let token = tokens.next() {
                if let element = inside {
                    switch token {
                    case .text(let body):
                        inside?.body += body

                    case .start(let tag) where tag.name == element.tag.name:
                        inside?.depth &+= 1

                    case .end(let tag) where tag.name == element.tag.name:
                        if element.depth > 0 {
                            inside?.depth &-= 1
                        } else {
                            Self.take(element.tag, body: element.body, into: &self)
                            inside = nil
                        }

                    default:
                        break
                    }
                    continue
                }
                main.read(token)
                preformatted.read(token, at: tokens.range, of: html)
                switch token {
                case .text(let words):
                    plain.append(contentsOf: words.utf8)

                case .start(let tag):
                    sources.append(contentsOf: Self.sources(of: tag))
                    describe(tag)
                    switch tag.name {
                    case "script", "style", "title", "noscript", "template":
                        inside = (tag, 0, "")

                    case "meta":
                        let key = tag[attribute: "property"] ?? tag[attribute: "name"] ?? tag[attribute: "itemprop"]
                        if let key = key?.lowercased(), let content = tag[attribute: "content"], meta[key] == nil {
                            let value = Self.collapsed(content)
                            if !value.isEmpty { meta[key] = value }
                        }

                    case "link":
                        if let rel = tag[attribute: "rel"]?.lowercased(), let href = tag[attribute: "href"] {
                            links.append(Link(rel: rel, href: .init(href), size: Self.size(tag[attribute: "sizes"])))
                        }

                    case "a":
                        close(open, over: plain)
                        open = tag[attribute: "href"].map { ($0, plain.count) }

                    default:
                        if Self.separates(tag) { plain.append(UInt8(ascii: " ")) }
                    }

                case .end(let tag):
                    if tag.name == "a" {
                        close(open, over: plain)
                        open = nil
                    } else if Self.separates(tag) {
                        plain.append(UInt8(ascii: " "))
                    }

                case .doctype, .comment, .instruction:
                    break
                }
            }
            if let element = inside { Self.take(element.tag, body: element.body, into: &self) }
            close(open, over: plain)
            main.close()
            blocks = main.blocks
            preformatted.close(at: html.utf8.count, of: html)
            markup = preformatted.markup
            text = Self.collapsed(String(decoding: plain, as: UTF8.self))
        }

        private mutating func close(_ anchor: (href: String, start: Int)?, over plain: [UInt8]) {
            guard let anchor else { return }
            let words = Self.collapsed(String(decoding: plain.dropFirst(anchor.start), as: UTF8.self))
            anchors.append(Anchor(href: .init(anchor.href), text: words))
        }

        private mutating func describe(_ tag: WHATWG.HTML.Token.Tag) {
            switch tag.name {
            case "html":
                guard language == nil, let written = tag[attribute: "lang"] else { return }
                do throws(IETF.RFC.`5646`.Error) {
                    language = try IETF.RFC.`5646`.Tag(written)
                } catch {
                    language = nil
                }

            case "h1", "h2", "h3", "h4", "h5", "h6":
                headings += tag.name.dropFirst().compactMap(\.wholeNumberValue)

            default:
                break
            }
        }

        private static func take(_ tag: WHATWG.HTML.Token.Tag, body: String, into page: inout Self) {
            if tag.name == "script" {
                let type = tag[attribute: "type"]?.lowercased() ?? ""
                if type.contains("ld+json") { page.data.append(body) }
                if let source = tag[attribute: "src"] {
                    page.loaded.append(WHATWG.URL.Reference(source))
                } else {
                    page.scripts.append(Script(type: type, body: body))
                }
            } else if tag.name == "title", page.title == nil {
                let value = collapsed(body)
                page.title = value.isEmpty ? nil : value
            }
        }

        static func sources(of tag: WHATWG.HTML.Token.Tag) -> [WHATWG.URL.Reference] {
            var found: [String] = []
            for name in ["src", "data-src", "data-lazy-src", "poster"] {
                if let value = tag[attribute: name] { found.append(value) }
            }
            if tag.name == "object", let value = tag[attribute: "data"] { found.append(value) }
            for name in ["srcset", "data-srcset", "data-lazy-srcset"] {
                guard let value = tag[attribute: name] else { continue }
                for candidate in value.split(separator: ",") {
                    if let address = candidate.split(whereSeparator: \.isWhitespace).first { found.append(String(address)) }
                }
            }
            return found.map { WHATWG.URL.Reference($0) }
        }

        static func separates(_ tag: WHATWG.HTML.Token.Tag) -> Bool {
            switch tag.display {
            case .block, .lineBreak: true
            case .inline, .none: false
            }
        }

        static func size(_ sizes: String?) -> Cardinal {
            guard let sizes else { return .zero }
            let widths = sizes.lowercased().split(separator: " ").compactMap { UInt($0.split(separator: "x").first ?? "") }
            return Cardinal(widths.max() ?? 0)
        }

        public static func collapsed(_ text: String) -> String {
            text.split(whereSeparator: \.isWhitespace).joined(separator: " ")
        }

        public static func decoded(_ text: String) -> String {
            guard text.contains("&") else { return text }
            var decoded = ""
            for token in WHATWG.HTML.Tokenizer("<textarea>" + text) {
                if case .text(let words) = token { decoded += words }
            }
            return decoded
        }
    }

    extension HTML.Page {
        public static func resolved(_ href: WHATWG.URL.Reference, at base: WHATWG.URL) -> WHATWG.URL? {
            guard !href.value.isEmpty, !href.value.hasPrefix("#"), let url = href.resolved(against: base) else { return nil }
            let text = url.description
            return text.hasPrefix("https://") || text.hasPrefix("http://") ? url : nil
        }

        public static func icon(_ page: Self, at base: WHATWG.URL) -> WHATWG.URL? {
            let touch = page.links.filter { $0.rel.contains("apple-touch-icon") }
            let icons = page.links.filter { $0.rel.split(separator: " ").contains("icon") }
            let pick = touch.max { $0.size < $1.size } ?? icons.max { $0.size < $1.size }
            return pick.flatMap { resolved($0.href, at: base) }
        }

        public static func link(_ page: Self, saying words: [String], at base: WHATWG.URL) -> WHATWG.URL? {
            let lowered = words.map { $0.lowercased() }
            return page.anchors
                .first { anchor in
                    let said = (anchor.href.value + " " + anchor.text).lowercased()
                    for word in lowered where said.contains(word) { return true }
                    return false
                }
                .flatMap { resolved($0.href, at: base) }
        }

        public func icon(at base: WHATWG.URL) -> WHATWG.URL? { Self.icon(self, at: base) }

        public func link(saying words: [String], at base: WHATWG.URL) -> WHATWG.URL? { Self.link(self, saying: words, at: base) }
    }
#endif
