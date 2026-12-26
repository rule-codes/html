#if Site
    public import HTML

    extension HTML.Site.Gallery.Card.Picture {
        public struct Mark: Sendable, Hashable {
            public let above: String
            public let below: String

            public init(above: String, _ below: String) {
                self.above = above
                self.below = below
            }
        }
    }

    extension HTML.Site.Gallery.Card.Picture.Mark: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.span { above }.class(HTML.Site.Class.above)
                HTML.span { below }.class(HTML.Site.Class.below)
            }
            .class(HTML.Site.Class.frame)
            .class(HTML.Site.Class.lettered)
            .attribute("aria-hidden", "true")
        }
    }
#endif
