#if Site
    public import HTML_CSS
    public import HTML_SVG

    extension HTML.Site.Sidebar {
        /// One place of the site: its glyph, which the rail shows alone, and its link.
        public struct Row: Sendable, Hashable {
            public var glyph: HTML.Drawing
            public var link: HTML.Site.Link
            /// The keys that lead to the place, shown beside its name under the cursor.
            public var keys: String?
            /// An attribute without a value that the site's own script finds the row by, such as `data-new`.
            public var hook: String?
            /// Whether the reader is in this place, whatever the page's address.
            public var on: Bool
            /// Whether the row shows in the rail alone, for a control that the open sidebar holds in its head.
            public var railed: Bool

            public init(
                _ link: HTML.Site.Link,
                glyph: HTML.Drawing,
                keys: String? = nil,
                hook: String? = nil,
                on: Bool = false,
                railed: Bool = false
            ) {
                self.link = link
                self.glyph = glyph
                self.keys = keys
                self.hook = hook
                self.on = on
                self.railed = railed
            }
        }
    }
#endif
