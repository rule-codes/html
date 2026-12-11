#if WhatwgUrl
    public import Ordinal
    public import WHATWG_HTML

    extension WHATWG.HTML.Page {
        public struct Link: Sendable, Hashable {
            public let rel: String
            // swift-linter:disable:next raw concept
            // REASON: the attribute's text as the page writes it, which can be relative or no valid URI; a browser, and resolved(_:at:), read it with the WHATWG URL parser, not RFC 3986.
            public let href: String
            public let size: Cardinal

            // swift-linter:disable:next raw concept
            // REASON: the attribute's text as the page writes it, which can be relative or no valid URI; a browser, and resolved(_:at:), read it with the WHATWG URL parser, not RFC 3986.
            public init(rel: String, href: String, size: Cardinal = .zero) {
                self.rel = rel
                self.href = href
                self.size = size
            }
        }
    }

#endif
