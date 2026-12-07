#if CSS
    import CSS

    extension HTML.Site {
        /// Where a page stands: the site whose head it holds, and the frame around its content. A site that
        /// serves another product's pages hands its setting, so those pages stand in its header and footer.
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
        /// A setting of its own for a product served by itself: the plain theme with the site's sheet, and a
        /// frame that holds only the mark.
        public init(mark: HTML.Site.Link) {
            self.init(
                site: HTML.Site(theme: .plain, style: .inline(HTML.Site.Sheet.text(.plain))),
                frame: HTML.Site.Frame(mark: mark)
            )
        }
    }
#endif
