#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Bar {
        /// The navigation bar's own element: the button that opens the sidebar, then the page's title and
        /// what the site sets at its end.
        public struct Strip<Title: HTML.View, Trailing: HTML.View> {
            public let open: String
            public let title: Title
            public let trailing: Trailing

            public init(open: String, @HTML.Builder title: () -> Title, @HTML.Builder trailing: () -> Trailing) {
                self.open = open
                self.title = title()
                self.trailing = trailing()
            }
        }
    }

    extension HTML.Site.Bar.Strip: Sendable where Title: Sendable, Trailing: Sendable {}

    extension HTML.Site.Bar.Strip: HTML.View {
        public var body: some HTML.View {
            HTML.header {
                HTML.button { HTML.Site.Glyph.side }
                    .class(HTML.Site.Class.icon, HTML.Site.Class.burger)
                    .attribute("type", "button")
                    .attribute("data-site-side", "")
                    .attribute("aria-label", open)
                    .attribute("aria-controls", HTML.Site.Sidebar.View.id)
                    .attribute("aria-expanded", "false")
                title
                trailing
            }
            .class(HTML.Site.Class.bar)
        }
    }
#endif
