#if Fetch && WhatwgUrl
    public import HTML
    public import HTML_Page
    public import IETF_RFC_3986
    import WHATWG_HTML

    extension HTML.Page.Fetch {
        public struct Crawl: Sendable, Hashable {
            public var fetched: [IETF.RFC.`3986`.URI]
            public var failed: [IETF.RFC.`3986`.URI]
            public var refused: [IETF.RFC.`3986`.URI]

            public init(
                fetched: [IETF.RFC.`3986`.URI] = [],
                failed: [IETF.RFC.`3986`.URI] = [],
                refused: [IETF.RFC.`3986`.URI] = []
            ) {
                self.fetched = fetched
                self.failed = failed
                self.refused = refused
            }
        }
    }
#endif
