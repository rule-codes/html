#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// What surrounds the content of every page of one site: the sidebar, the navigation bar a
        /// narrow screen shows above the page, and the footer's notice and links.
        ///
        /// A product that draws pages for a site it does not own takes a frame as a value, so its
        /// pages stand in that site's sidebar and footer.
        public struct Frame: Sendable, Hashable {
            public var sidebar: HTML.Site.Sidebar
            public var bar: HTML.Site.Bar
            public var notice: String?
            public var footer: [HTML.Site.Link]

            public init(
                sidebar: HTML.Site.Sidebar,
                bar: HTML.Site.Bar,
                notice: String? = nil,
                footer: [HTML.Site.Link] = []
            ) {
                self.sidebar = sidebar
                self.bar = bar
                self.notice = notice
                self.footer = footer
            }
        }
    }

    extension HTML.Site.Frame {
        /// A frame whose navigation bar is the one that belongs to its sidebar.
        public init(sidebar: HTML.Site.Sidebar, notice: String? = nil, footer: [HTML.Site.Link] = []) {
            self.init(sidebar: sidebar, bar: HTML.Site.Bar(sidebar), notice: notice, footer: footer)
        }
    }
#endif
