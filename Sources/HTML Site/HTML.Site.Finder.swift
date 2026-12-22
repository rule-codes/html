#if Site
    public import HTML_CSS

    extension HTML.Site {
        public struct Finder: Sendable, Hashable {
            public var action: String
            public var field: String
            public var value: String
            public var kept: [HTML.Site.Field]
            public var source: String
            public var labels: Labels

            public init(action: String, field: String = "q", value: String = "", kept: [HTML.Site.Field] = [], source: String, labels: Labels) {
                self.action = action
                self.field = field
                self.value = value
                self.kept = kept
                self.source = source
                self.labels = labels
            }
        }
    }

    extension HTML.Site.Finder {
        public static let id = "site-finder"
        public static let list = "site-finder-list"
        public static let hook = "data-site-finder"
        public static let keys = "⌘K"
    }
#endif
