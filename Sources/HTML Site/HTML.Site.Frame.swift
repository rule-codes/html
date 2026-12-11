#if Site
    public import HTML_CSS

    extension HTML.Site {
        public struct Frame: Sendable, Hashable {
            public var sidebar: HTML.Site.Sidebar
            public var bar: HTML.Site.Bar
            public var notice: String?
            public var footer: [HTML.Site.Link]
            public var finder: HTML.Site.Finder?

            public init(
                sidebar: HTML.Site.Sidebar,
                bar: HTML.Site.Bar,
                notice: String? = nil,
                footer: [HTML.Site.Link] = [],
                finder: HTML.Site.Finder? = nil
            ) {
                self.sidebar = sidebar
                self.bar = bar
                self.notice = notice
                self.footer = footer
                self.finder = finder
            }
        }
    }

    extension HTML.Site.Frame {
        public init(sidebar: HTML.Site.Sidebar, notice: String? = nil, footer: [HTML.Site.Link] = [], finder: HTML.Site.Finder? = nil) {
            self.init(sidebar: sidebar, bar: HTML.Site.Bar(sidebar), notice: notice, footer: footer, finder: finder)
        }
    }
#endif
