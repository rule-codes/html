#if WhatwgUrl || Fetch
    public import WHATWG_HTML
    extension WHATWG.HTML.Page {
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
