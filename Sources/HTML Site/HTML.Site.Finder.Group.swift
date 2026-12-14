#if Site
    public import Cardinal
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Group<Options: HTML.View> {
            public let title: String
            public let most: Cardinal
            public let glyph: HTML.Drawing?
            public let options: Options

            public init(_ title: String, most: Cardinal = 4, glyph: HTML.Drawing? = nil, @HTML.Builder options: () -> Options) {
                self.title = title
                self.most = most
                self.glyph = glyph
                self.options = options()
            }
        }
    }

    extension HTML.Site.Finder.Group: Sendable where Options: Sendable {}

    extension HTML.Site.Finder.Group: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.p { title }.class(HTML.Site.Class.fhd)
                if let glyph {
                    HTML.Tag.Element(tag: "template") { glyph }.class(HTML.Site.Class.fglyph)
                }
                options
            }
            .class(HTML.Site.Class.fgroup)
            .attribute("role", "group")
            .attribute("aria-label", title)
            .attribute("data-most", "\(most)")
        }
    }
#endif
