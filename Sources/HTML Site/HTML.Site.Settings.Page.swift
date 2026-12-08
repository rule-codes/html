#if Site
    public import HTML_CSS

    extension HTML.Site.Settings {
        /// The settings page: its title, the address of the person it is drawn for, and its sections.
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
#endif
