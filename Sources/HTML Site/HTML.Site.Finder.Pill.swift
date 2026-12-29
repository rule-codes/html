#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Pill<Art: HTML.View> {
            public let link: HTML.Site.Link
            public let art: Art

            public init(_ link: HTML.Site.Link, @HTML.Builder art: () -> Art) {
                self.link = link
                self.art = art()
            }
        }
    }

    extension HTML.Site.Finder.Pill where Art == HTML.Empty {
        public init(_ link: HTML.Site.Link) {
            self.init(link) { HTML.Empty() }
        }
    }

    extension HTML.Site.Finder.Pill: Sendable where Art: Sendable {}

    extension HTML.Site.Finder.Pill: HTML.View {
        public var body: some HTML.View {
            HTML.li {
                HTML.a(href: .init(value: link.address)) {
                    art
                    link.label
                }
                .class(HTML.Site.Class.fpill)
            }
        }
    }

    extension HTML.Site.Finder.Pill: Swift.Equatable where Art: Swift.Equatable {}
    extension HTML.Site.Finder.Pill: Swift.Hashable where Art: Swift.Hashable {}
#endif
