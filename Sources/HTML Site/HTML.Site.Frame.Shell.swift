#if Site
    public import HTML_CSS

    extension HTML.Site.Frame {
        /// The frame's outer element: the sidebar, the button that closes the drawer, and what stands beside
        /// the sidebar; then the script that makes the buttons work.
        public struct Shell<Side: HTML.View, Content: HTML.View> {
            public let close: String
            public let states: [HTML.Class.Name]
            public let side: Side
            public let content: Content

            /// `states` are the site's own classes on the shell, for what its own sheet styles.
            public init(
                close: String,
                states: [HTML.Class.Name] = [],
                @HTML.Builder side: () -> Side,
                @HTML.Builder content: () -> Content
            ) {
                self.close = close
                self.states = states
                self.side = side()
                self.content = content()
            }
        }
    }

    extension HTML.Site.Frame.Shell: Sendable where Side: Sendable, Content: Sendable {}

    extension HTML.Site.Frame.Shell {
        public static var id: String { "site-shell" }
    }

    extension HTML.Site.Frame.Shell: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.script { HTML.Site.Frame.Script.restoring }
                side
                HTML.button { HTML.Empty() }
                    .class(HTML.Site.Class.scrim)
                    .attribute("type", "button")
                    .attribute("tabindex", "-1")
                    .attribute("data-site-shut", "")
                    .attribute("aria-label", close)
                content
            }
            .class([HTML.Site.Class.shell] + states)
            .attribute("id", Self.id)
            HTML.script { HTML.Site.Frame.Script.source }
        }
    }
#endif
