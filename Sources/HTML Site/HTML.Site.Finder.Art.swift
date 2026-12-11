#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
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
