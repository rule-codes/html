#if Site
    public import HTML_CSS

    extension HTML.Site.Fragment {
        public struct Title: Sendable, Hashable {
            public var field: String
            public var pattern: String
            public var empty: String

            public init(field: String, _ pattern: String, empty: String) {
                self.field = field
                self.pattern = pattern
                self.empty = empty
            }
        }
    }

    extension HTML.Site.Fragment.Title {
        public static let slot = "{}"
    }
#endif
