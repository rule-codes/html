#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site {
        public struct Scroller<Item: HTML.View & Sendable>: Sendable {
            public let items: [Item]
            public let previous: String
            public let next: String

            public init(_ items: [Item], previous: String, next: String) {
                self.items = items
                self.previous = previous
                self.next = next
            }
        }
    }

    extension HTML.Site.Scroller: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.span {
                    HTML.button { HTML.Site.Glyph.previous }
                        .class(HTML.Site.Class.round)
                        .attribute("type", "button")
                        .attribute("data-scroll", "-1")
                        .attribute("aria-label", previous)
                    HTML.button { HTML.Site.Glyph.next }
                        .class(HTML.Site.Class.round)
                        .attribute("type", "button")
                        .attribute("data-scroll", "1")
                        .attribute("aria-label", next)
                }
                .class(HTML.Site.Class.arrows)
                HTML.ul {
                    items.map { item in HTML.li { item } }
                }
                .attribute("tabindex", "0")
                .class(HTML.Site.Class.track)
                HTML.div {
                    items.map { _ in HTML.span {} }
                }
                .class(HTML.Site.Class.dots)
                .attribute("aria-hidden", "true")
            }
            .attribute("data-scroller", "")
            .class(HTML.Site.Class.scroller)
        }
    }
#endif
