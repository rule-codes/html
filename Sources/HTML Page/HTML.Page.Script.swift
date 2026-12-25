#if WhatwgUrl || Fetch || Ledger
    public import HTML
    import WHATWG_HTML
    extension HTML.Page {
        public struct Script: Sendable, Hashable {
            public let type: String
            public let body: String

            public init(type: String, body: String) {
                self.type = type
                self.body = body
            }
        }
    }
#endif
