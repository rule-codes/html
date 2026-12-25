#if WhatwgUrl || Fetch || Ledger
    public import HTML
    import WHATWG_HTML
    public import WHATWG_URL

    extension HTML.Page {
        public struct Anchor: Sendable, Hashable {
            public let href: WHATWG.URL.Reference
            public let text: String

            public init(href: WHATWG.URL.Reference, text: String) {
                self.href = href
                self.text = text
            }
        }
    }
#endif
