#if Site
    public import HTML_CSS

    extension HTML.Site.Sidebar {
        public struct Column<Content: HTML.View> {
            public let label: String
            public let content: Content

            public init(label: String, @HTML.Builder content: () -> Content) {
                self.label = label
                self.content = content()
            }
        }
    }

    extension HTML.Site.Sidebar.Column: Sendable where Content: Sendable {}

    extension HTML.Site.Sidebar.Column: HTML.View {
        public var body: some HTML.View {
            HTML.nav { content }
                .class(HTML.Site.Class.side)
                .attribute("id", HTML.Site.Sidebar.View.id)
                .attribute("aria-label", label)
        }
    }

    extension HTML.Site.Sidebar.Column: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Sidebar.Column: Swift.Hashable where Content: Swift.Hashable {}
#endif
