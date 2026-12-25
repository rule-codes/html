#if Site
    public import HTML_CSS
    import Product_Macro

    extension HTML.Site {
        @Memberwise
        public struct Frame: Sendable, Hashable {
            public var sidebar: HTML.Site.Sidebar
            public var bar: HTML.Site.Bar
            public var notice: String?
            public var footer: [HTML.Site.Link] = []
            public var finder: HTML.Site.Finder?
        }
    }

    extension HTML.Site.Frame {
        public init(sidebar: HTML.Site.Sidebar, notice: String? = nil, footer: [HTML.Site.Link] = [], finder: HTML.Site.Finder? = nil) {
            self.init(sidebar: sidebar, bar: HTML.Site.Bar(sidebar), notice: notice, footer: footer, finder: finder)
        }
    }
#endif
