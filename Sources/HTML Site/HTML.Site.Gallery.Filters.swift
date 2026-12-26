#if Site
    public import HTML

    extension HTML.Site.Gallery {
        public struct Filters: Sendable, Hashable {
            public let chips: HTML.Site.Chips
            public let menus: [Menu]

            public init(_ chips: HTML.Site.Chips, menus: [Menu] = []) {
                self.chips = chips
                self.menus = menus
            }
        }
    }

    extension HTML.Site.Gallery.Filters {
        public static let group = "site-filters"
    }

    extension HTML.Site.Gallery.Filters: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.div {
                    chips
                    if !menus.isEmpty {
                        HTML.div { menus.map { menu in menu } }.class(HTML.Site.Class.choosers)
                    }
                }
                .class(HTML.Site.Class.strip)
            }
            .class(HTML.Site.Class.filters)
        }
    }
#endif
