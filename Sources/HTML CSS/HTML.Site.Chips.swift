#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A row of links between the pages of one section, each drawn as a chip. The link whose
        /// address is `current` is marked as the page the reader is on. `label` names the row for a screen reader
        /// where a page has more than one.
        public struct Chips: Sendable, Hashable {
            public let links: [HTML.Site.Link]
            public let current: String?
            public let label: String?

            public init(_ links: [HTML.Site.Link], current: String? = nil, label: String? = nil) {
                self.links = links
                self.current = current
                self.label = label
            }
        }
    }

    extension HTML.Site.Chips: HTML.View {
        public var body: some HTML.View {
            HTML.nav {
                links.map { link in
                    HTML.a(href: .init(value: link.address)) {
                        link.label
                        if let count = link.count, count > 0 {
                            HTML.span { "\(count)" }.class(HTML.Site.Class.count)
                        }
                    }
                    .attribute("aria-current", link.address == current ? "page" : nil)
                }
            }
            .class(HTML.Site.Class.chips)
            .attribute("aria-label", label)
        }
    }
#endif
