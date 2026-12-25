#if Site
    public import HTML_CSS
    public import HTML_SVG
    import Product_Macro

    extension HTML.Site {
        @Memberwise
        public struct Sidebar: Sendable, Hashable {
            public var mark: HTML.Site.Link
            public var logo: HTML.Drawing?
            public var search: HTML.Site.Link?
            public var rows: [Row] = []
            public var person: HTML.Site.Person?
            public var menu: [HTML.Site.Menu.Entry] = []
            public var labels: Labels
        }
    }
#endif
