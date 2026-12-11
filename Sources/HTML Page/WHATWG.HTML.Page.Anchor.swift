#if WhatwgUrl
    public import WHATWG_HTML

    extension WHATWG.HTML.Page {
        public struct Anchor: Sendable, Hashable {
            // swift-linter:disable:next raw concept
            // REASON: the attribute's text as the page writes it, which can be relative or no valid URI; a browser, and resolved(_:at:), read it with the WHATWG URL parser, not RFC 3986.
            public let href: String
            public let text: String

            // swift-linter:disable:next raw concept
            // REASON: the attribute's text as the page writes it, which can be relative or no valid URI; a browser, and resolved(_:at:), read it with the WHATWG URL parser, not RFC 3986.
            public init(href: String, text: String) {
                self.href = href
                self.text = text
            }
        }
    }
#endif
