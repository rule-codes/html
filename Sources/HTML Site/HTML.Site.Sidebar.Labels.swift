#if Site
    public import HTML_CSS
    import Product_Macro

    extension HTML.Site.Sidebar {
        @Memberwise
        public struct Labels: Sendable, Hashable {
            public var name: String
            public var toggle: String
            public var close: String
            public var account: String
            public var guest: String
            public var absent: String
        }
    }
#endif
