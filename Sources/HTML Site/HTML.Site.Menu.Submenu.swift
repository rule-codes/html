#if Site
    public import HTML_CSS

    extension HTML.Site.Menu {
        /// An entry that folds open a second menu beside the first, with its links.
        public struct Submenu: Sendable, Hashable {
            public var label: String
            public var glyph: HTML.Drawing
            public var links: [HTML.Site.Link]

            public init(_ label: String, glyph: HTML.Drawing = HTML.Site.Glyph.help, links: [HTML.Site.Link]) {
                self.label = label
                self.glyph = glyph
                self.links = links
            }
        }
    }

    extension HTML.Site.Menu.Submenu: HTML.View {
        public var body: some HTML.View {
            HTML.details {
                HTML.summary {
                    glyph
                    HTML.span { label }
                    HTML.Site.Glyph.chevron
                }
                HTML.div {
                    links.map { link in
                        HTML.a(href: .init(value: link.address)) { link.label }
                    }
                }
                .class(HTML.Site.Class.sub)
            }
            .class(HTML.Site.Class.help)
        }
    }
#endif
