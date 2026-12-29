#if Site
    public import HTML_CSS

    extension HTML.Site.Settings {
        public struct Page<Content: HTML.View> {
            public let title: String
            public let address: String?
            public let content: Content

            public init(title: String, address: String? = nil, @HTML.Builder content: () -> Content) {
                self.title = title
                self.address = address
                self.content = content()
            }
        }
    }

    extension HTML.Site.Settings.Page: Sendable where Content: Sendable {}

    extension HTML.Site.Settings.Page: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.div {
                    HTML.h1 { title }
                    if let address {
                        HTML.p { address }
                    }
                }
                .class(HTML.Site.Class.sethead)
                content
            }
            .class(HTML.Site.Class.settings)
        }
    }

    extension HTML.Site.Settings.Page: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Settings.Page: Swift.Hashable where Content: Swift.Hashable {}
#endif
