#if Site
    public import HTML_CSS
    public import HTML_SVG

    extension HTML.Site {
        /// The column beside every page of one site: the mark that leads home, one row for each place,
        /// and at its foot the person the page is drawn for, with the menu that person opens.
        ///
        /// On a wide screen it stands beside the content and collapses to a rail of glyphs. On a narrow
        /// screen it is a drawer that the navigation bar opens.
        public struct Sidebar: Sendable, Hashable {
            public var mark: HTML.Site.Link
            /// The mark's drawing, which stands before its name and alone in the rail.
            public var logo: HTML.Drawing?
            /// Where the site is searched: a control in the head, and a row in the rail.
            public var search: HTML.Site.Link?
            public var rows: [Row]
            public var person: HTML.Site.Person?
            public var menu: [HTML.Site.Link]
            /// The control in the person's menu that chooses the page's scheme.
            public var themes: Themes?
            public var labels: Labels

            public init(
                mark: HTML.Site.Link,
                logo: HTML.Drawing? = nil,
                search: HTML.Site.Link? = nil,
                rows: [Row] = [],
                person: HTML.Site.Person? = nil,
                menu: [HTML.Site.Link] = [],
                themes: Themes? = nil,
                labels: Labels
            ) {
                self.mark = mark
                self.logo = logo
                self.search = search
                self.rows = rows
                self.person = person
                self.menu = menu
                self.themes = themes
                self.labels = labels
            }
        }
    }
#endif
