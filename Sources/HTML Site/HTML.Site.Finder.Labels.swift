#if Site
    public import HTML_CSS
    import Product_Macro

    extension HTML.Site.Finder {
        @Memberwise
        public struct Labels: Sendable, Hashable {
            public var name: String
            public var placeholder: String
            public var close: String
            public var move: String
            public var open: String
            public var shut: String
            public var unavailable: String
        }
    }
#endif
