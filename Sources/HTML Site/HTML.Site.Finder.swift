#if Site
    public import HTML_CSS
    import Product_Macro

    extension HTML.Site {
        @Memberwise
        public struct Finder: Sendable, Hashable {
            public var action: String
            public var field: String = "q"
            public var value: String = ""
            public var kept: [HTML.Site.Field] = []
            public var source: String
            public var recent: String? = nil
            public var labels: Labels
        }
    }

    extension HTML.Site.Finder {
        public static let id = "site-finder"
        public static let list = "site-finder-list"
        public static let hook = "data-site-finder"
        public static let keys = "⌘K"
        public static let mark = "data-site-finder-answer"
    }
#endif
