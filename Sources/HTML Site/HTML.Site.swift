#if Site
    public import HTML_CSS
    import Product_Macro

    extension HTML {
        @Memberwise
        public struct Site: Sendable, Hashable {
            public var theme: HTML.Theme
            public var style: Style
            public var icon: Icon?
            public var touchIcon: String?
            public var manifest: String?
            public var preview: Preview?
            public var viewport: String = "width=device-width, initial-scale=1"
        }
    }
#endif
