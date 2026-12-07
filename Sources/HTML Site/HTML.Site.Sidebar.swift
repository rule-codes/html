#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// The column beside every page of one site: the mark that leads home, one row for each place,
        /// and at its foot the person the page is drawn for, with the menu that person opens.
        ///
        /// On a wide screen it stands beside the content and collapses to a rail of glyphs. On a narrow
        /// screen it is a drawer that the navigation bar opens.
        public struct Sidebar: Sendable, Hashable {
            public var mark: HTML.Site.Link
            public var rows: [Row]
            public var person: HTML.Site.Person?
            public var menu: [HTML.Site.Link]
            public var labels: Labels

            public init(
                mark: HTML.Site.Link,
                rows: [Row] = [],
                person: HTML.Site.Person? = nil,
                menu: [HTML.Site.Link] = [],
                labels: Labels
            ) {
                self.mark = mark
                self.rows = rows
                self.person = person
                self.menu = menu
                self.labels = labels
            }
        }
    }
#endif
