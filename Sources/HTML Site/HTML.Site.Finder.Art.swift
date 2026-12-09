#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        /// A line drawing on a tile, the picture of an option or a pill.
        public struct Art: Sendable, Hashable {
            public let glyph: HTML.Drawing?

            public init(_ glyph: HTML.Drawing? = nil) {
                self.glyph = glyph
            }
        }
    }

    extension HTML.Site.Finder.Art: HTML.View {
        public var body: some HTML.View {
            HTML.span {
                if let glyph { glyph }
            }
            .class(HTML.Site.Class.fart)
        }
    }
#endif
