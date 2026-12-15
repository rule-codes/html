#if Site
    public import HTML_CSS

    extension HTML.Site {
        public struct Fragment: Sendable, Hashable {
            public var name: String
            public var target: String
            public var title: Title?
            public var failure: String?

            public init(_ name: String, target: String, title: Title? = nil, failure: String? = nil) {
                self.name = name
                self.target = target
                self.title = title
                self.failure = failure
            }
        }
    }

    extension HTML.Site.Fragment {
        public static let header = "X-Fragment"
    }
#endif
