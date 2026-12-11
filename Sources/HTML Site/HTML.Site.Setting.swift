#if Site
    public import HTML_CSS

    extension HTML.Site {
        public struct Setting: Sendable, Hashable {
            public var site: HTML.Site
            public var frame: HTML.Site.Frame

            public init(site: HTML.Site, frame: HTML.Site.Frame) {
                self.site = site
                self.frame = frame
            }
        }
    }

    extension HTML.Site.Setting {
        public init(mark: HTML.Site.Link, labels: HTML.Site.Sidebar.Labels) {
            self.init(
                site: HTML.Site(theme: .plain, style: .inline(HTML.Site.Frame.Sheet.text(.plain))),
                frame: HTML.Site.Frame(sidebar: HTML.Site.Sidebar(mark: mark, labels: labels))
            )
        }
    }
#endif
