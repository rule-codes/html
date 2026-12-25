#if WhatwgUrl || Fetch || Ledger
    public import HTML
    import Ordinal
    import WHATWG_HTML
    public import WHATWG_URL

    extension HTML.Page {
        public struct Link: Sendable, Hashable {
            public let rel: String
            public let href: WHATWG.URL.Reference
            public let size: Cardinal

            public init(rel: String, href: WHATWG.URL.Reference, size: Cardinal = .zero) {
                self.rel = rel
                self.href = href
                self.size = size
            }
        }
    }

#endif
