#if Site
    public import HTML_CSS
    public import HTML_SVG

    extension HTML.Site {
        public struct Sidebar: Sendable, Hashable {
            public var mark: HTML.Site.Link
            public var logo: HTML.Drawing?
            public var search: HTML.Site.Link?
            public var rows: [Row]
            public var person: HTML.Site.Person?
            public var menu: [HTML.Site.Menu.Entry]
            public var labels: Labels

            public init(
                mark: HTML.Site.Link,
                logo: HTML.Drawing? = nil,
                search: HTML.Site.Link? = nil,
                rows: [Row] = [],
                person: HTML.Site.Person? = nil,
                menu: [HTML.Site.Menu.Entry] = [],
                labels: Labels
            ) {
                self.mark = mark
                self.logo = logo
                self.search = search
                self.rows = rows
                self.person = person
                self.menu = menu
                self.labels = labels
            }
        }
    }
#endif
