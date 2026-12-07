#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// Where a page stands: the site whose head it holds, and the frame around its content. A site that
        /// serves another product's pages hands its setting, so those pages stand in its sidebar and footer.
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
        /// A setting of its own for a product served by itself: the plain theme with the frame's sheet, and a
        /// sidebar that holds only the mark.
        public init(mark: HTML.Site.Link, labels: HTML.Site.Sidebar.Labels) {
            self.init(
                site: HTML.Site(theme: .plain, style: .inline(HTML.Site.Frame.Sheet.text(.plain))),
                frame: HTML.Site.Frame(sidebar: HTML.Site.Sidebar(mark: mark, labels: labels))
            )
        }
    }
#endif
