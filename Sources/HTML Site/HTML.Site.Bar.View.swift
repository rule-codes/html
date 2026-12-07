#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Bar {
        /// The navigation bar as a page shows it: only a narrow screen shows it.
        public struct View: Sendable {
            public let bar: HTML.Site.Bar

            public init(_ bar: HTML.Site.Bar) {
                self.bar = bar
            }
        }
    }

    extension HTML.Site.Bar.View: HTML.View {
        public var body: some HTML.View {
            HTML.header {
                HTML.button { HTML.Site.Glyph.side }
                    .class(HTML.Site.Class.icon, HTML.Site.Class.burger)
                    .attribute("type", "button")
                    .attribute("data-site-side", "")
                    .attribute("aria-label", bar.open)
                    .attribute("aria-controls", HTML.Site.Sidebar.View.id)
                    .attribute("aria-expanded", "false")
                HTML.a(href: .init(value: bar.mark.address)) { bar.mark.label }
                    .class(HTML.Site.Class.mark)
                if let trailing = bar.trailing {
                    HTML.a(href: .init(value: trailing.address)) { trailing.label }
                        .class(HTML.Site.Class.pill)
                }
            }
            .class(HTML.Site.Class.bar)
        }
    }
#endif
