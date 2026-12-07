#if Site
    public import HTML_CSS
    public import HTML_SVG

    extension HTML.Site.Sidebar {
        /// One place of the site: its glyph, which the rail shows alone, and its link.
        public struct Row: Sendable, Hashable {
            public var glyph: HTML.Drawing
            public var link: HTML.Site.Link

            public init(_ link: HTML.Site.Link, glyph: HTML.Drawing) {
                self.link = link
                self.glyph = glyph
            }
        }
    }
#endif
