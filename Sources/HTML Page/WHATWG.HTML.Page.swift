#if WhatwgUrl
    import Ordinal
    public import WHATWG_HTML
    public import WHATWG_URL
    import WHATWG_HTML_Shared
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML {
        /// What an HTML page says about itself: its title, its meta values, its links, its anchors, its JSON-LD scripts
        /// and its text. The page is read with the WHATWG tokenizer, so every value arrives with its character references
        /// decoded once, and what a comment, a script, a style, a `noscript` or a `template` holds is not page text.
        public struct Page: Sendable, Hashable {
            /// The first `title`, its white space collapsed; nil when it is empty.
            public var title: String?
            /// Each meta element's `content`, keyed by its `property`, `name` or `itemprop` in lowercase; the first wins.
            public var meta: [String: String]
            /// Every `link` with a `rel` and an `href`, in order.
            public var links: [Link]
            /// Every `a` with an `href`, in order, with the text it holds.
            public var anchors: [Anchor]
            /// The text of every script whose type is JSON-LD, in order.
            public var data: [String]
            /// The page's text, its white space collapsed.
            public var text: String

            public init(
                title: String? = nil,
                meta: [String: String] = [:],
                links: [Link] = [],
                anchors: [Anchor] = [],
                data: [String] = [],
                text: String = ""
            ) {
                self.title = title
                self.meta = meta
                self.links = links
                self.anchors = anchors
                self.data = data
                self.text = text
            }
        }
    }

    extension WHATWG.HTML.Page {
        /// The page as the WHATWG tokenizer reads `html`. Nothing is invented from a broken page: what cannot be read is
        /// left out.
        public init(_ html: String) {
            self.init()
            var plain: [UInt8] = []
            var open: (href: String, start: Int)?
            var inside: (tag: WHATWG.HTML.Token.Tag, depth: Int, body: String)?
            for token in WHATWG.HTML.Tokenizer(html) {
                if let element = inside {
                    switch token {
                    case .text(let body):
                        inside?.body += body

                    case .start(let tag) where tag.name == element.tag.name:
                        inside?.depth += 1

                    case .end(let tag) where tag.name == element.tag.name:
                        if element.depth > 0 {
                            inside?.depth -= 1
                        } else {
                            Self.take(element.tag, body: element.body, into: &self)
                            inside = nil
                        }

                    default:
                        break
                    }
                    continue
                }
                switch token {
                case .text(let words):
                    plain.append(contentsOf: words.utf8)

                case .start(let tag):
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
                            links.append(Link(rel: rel, href: href, size: Self.size(tag[attribute: "sizes"])))
                        }

                    case "a":
                        open = tag[attribute: "href"].map { ($0, plain.count) }

                    default:
                        plain.append(UInt8(ascii: " "))
                    }

                case .end(let tag):
                    if tag.name == "a" {
                        if let anchor = open {
                            let words = Self.collapsed(String(decoding: plain[anchor.start...], as: UTF8.self))
                            anchors.append(Anchor(href: anchor.href, text: words))
                        }
                        open = nil
                    } else {
                        plain.append(UInt8(ascii: " "))
                    }

                case .doctype, .comment, .instruction:
                    break
                }
            }
            if let element = inside { Self.take(element.tag, body: element.body, into: &self) }
            text = Self.collapsed(String(decoding: plain, as: UTF8.self))
        }

        /// Keeps the body of an element whose content is not page text: a JSON-LD script, or the first title.
        private static func take(_ tag: WHATWG.HTML.Token.Tag, body: String, into page: inout Self) {
            if tag.name == "script", tag[attribute: "type"]?.lowercased().contains("ld+json") == true {
                page.data.append(body)
            } else if tag.name == "title", page.title == nil {
                let value = collapsed(body)
                page.title = value.isEmpty ? nil : value
            }
        }

        /// The largest width a `sizes` attribute names, such as 180 for `32x32 180x180`; 0 for none or `any`.
        static func size(_ sizes: String?) -> Cardinal {
            guard let sizes else { return .zero }
            let widths = sizes.lowercased().split(separator: " ").compactMap { UInt($0.split(separator: "x").first ?? "") }
            return Cardinal(widths.max() ?? 0)
        }

        /// The text with each run of white space made one space, and none at either end.
        public static func collapsed(_ text: String) -> String {
            text.split(whereSeparator: \.isWhitespace).joined(separator: " ")
        }

        /// The text with its character references decoded as the tokenizer decodes text in RCDATA, as in a `textarea`:
        /// for a value that is not markup, such as a string in a JSON-LD script.
        public static func decoded(_ text: String) -> String {
            guard text.contains("&") else { return text }
            var decoded = ""
            for token in WHATWG.HTML.Tokenizer("<textarea>" + text) {
                if case .text(let words) = token { decoded += words }
            }
            return decoded
        }
    }

    extension WHATWG.HTML.Page {
        // swift-linter:disable:next raw concept
        // REASON: the attribute's text as the page writes it, which can be relative or no valid URI; a browser, and resolved(_:at:), read it with the WHATWG URL parser, not RFC 3986.
        /// The address `href` names on a page at `base`, as a browser resolves it; nil when it is empty, only a fragment,
        /// or not an http or https address.
        public static func resolved(_ href: String, at base: WHATWG.URL) -> WHATWG.URL? {
            guard !href.isEmpty, !href.hasPrefix("#"), let url = WHATWG.URL(parsing: href, base: base) else { return nil }
            let text = url.description
            return text.hasPrefix("https://") || text.hasPrefix("http://") ? url : nil
        }

        /// The page's icon: the largest `apple-touch-icon`, else the largest `icon`, resolved against `base`.
        public static func icon(_ page: Self, at base: WHATWG.URL) -> WHATWG.URL? {
            let touch = page.links.filter { $0.rel.contains("apple-touch-icon") }
            let icons = page.links.filter { $0.rel.split(separator: " ").contains("icon") }
            let pick = touch.max { $0.size < $1.size } ?? icons.max { $0.size < $1.size }
            return pick.flatMap { resolved($0.href, at: base) }
        }

        /// The first anchor whose address or text holds one of `words`, ignoring case, resolved against `base`.
        public static func link(_ page: Self, saying words: [String], at base: WHATWG.URL) -> WHATWG.URL? {
            let lowered = words.map { $0.lowercased() }
            return page.anchors
                .first { anchor in
                    let said = (anchor.href + " " + anchor.text).lowercased()
                    return lowered.contains { said.contains($0) }
                }
                .flatMap { resolved($0.href, at: base) }
        }

        public func icon(at base: WHATWG.URL) -> WHATWG.URL? { Self.icon(self, at: base) }

        public func link(saying words: [String], at base: WHATWG.URL) -> WHATWG.URL? { Self.link(self, saying: words, at: base) }
    }
#endif
