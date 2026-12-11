#if Site
    public import HTML_CSS
    public import HTML_SVG

    extension HTML.Site.Sidebar {
        public struct Row: Sendable, Hashable {
            public var glyph: HTML.Drawing
            public var link: HTML.Site.Link
            public var keys: String?
            public var hook: String?
            public var on: Bool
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
