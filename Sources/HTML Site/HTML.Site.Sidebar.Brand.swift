#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Sidebar {
        public struct Brand<Mark: HTML.View, Actions: HTML.View> {
            public let toggle: HTML.Site.Sidebar.Tip
            public let mark: Mark
            public let actions: Actions

            public init(toggle: HTML.Site.Sidebar.Tip, @HTML.Builder mark: () -> Mark, @HTML.Builder actions: () -> Actions) {
                self.toggle = toggle
                self.mark = mark()
                self.actions = actions()
            }
        }
    }

    extension HTML.Site.Sidebar.Brand: Sendable where Mark: Sendable, Actions: Sendable {}

    extension HTML.Site.Sidebar.Brand: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                mark
                actions
                HTML.button {
                    HTML.Site.Glyph.side
                    toggle
                }
                .class(HTML.Site.Class.icon)
                .attribute("type", "button")
                .attribute("data-site-side", "")
                .attribute("aria-label", toggle.text)
                .attribute("aria-controls", HTML.Site.Sidebar.View.id)
                .attribute("aria-expanded", "true")
                .attribute("aria-keyshortcuts", "Meta+Shift+S Control+Shift+S")
            }
            .class(HTML.Site.Class.brand)
        }
    }

    extension HTML.Site.Sidebar.Brand: Swift.Equatable where Mark: Swift.Equatable, Actions: Swift.Equatable {}
    extension HTML.Site.Sidebar.Brand: Swift.Hashable where Mark: Swift.Hashable, Actions: Swift.Hashable {}
#endif
