#if Site
    public import HTML_CSS

    extension HTML.Site.Sidebar {
        /// The sidebar's own element, which the buttons control: what stands in it is the site's.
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
#endif
