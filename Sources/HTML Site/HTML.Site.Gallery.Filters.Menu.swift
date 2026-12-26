#if Site
    public import HTML

    extension HTML.Site.Gallery.Filters {
        public struct Menu: Sendable, Hashable {
            public let label: String
            public let options: [HTML.Site.Choices.Option]

            public init(_ label: String, options: [HTML.Site.Choices.Option]) {
                self.label = label
                self.options = options
            }
        }
    }

    extension HTML.Site.Gallery.Filters.Menu: HTML.View {
        public var body: some HTML.View {
            HTML.details {
                HTML.summary { label }
                HTML.ul {
                    options.map { option in
                        HTML.li {
                            HTML.a(href: .init(value: option.address)) { option.label }
                                .attribute("aria-current", option.chosen ? "true" : nil)
                        }
                    }
                }
            }
            .class(HTML.Site.Class.chooser)
            .attribute("name", HTML.Site.Gallery.Filters.group)
        }
    }
#endif
