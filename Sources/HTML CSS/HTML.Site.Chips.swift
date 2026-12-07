#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A row of links between the pages of one section, each drawn as a chip. The link whose
        /// address is `current` is marked as the page the reader is on.
        public struct Chips: Sendable, Hashable {
            public let links: [HTML.Site.Link]
            public let current: String?

            public init(_ links: [HTML.Site.Link], current: String? = nil) {
                self.links = links
                self.current = current
            }
        }
    }

    extension HTML.Site.Chips: HTML.View {
        public var body: some HTML.View {
            HTML.nav {
                links.map { link in
                    HTML.a(href: .init(value: link.address)) { link.label }
                        .attribute("aria-current", link.address == current ? "page" : nil)
                }
            }
            .class(HTML.Site.Class.chips)
        }
    }
#endif
