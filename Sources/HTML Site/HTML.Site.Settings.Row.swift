#if Site
    public import HTML_CSS

    extension HTML.Site.Settings {
        /// One row of a section: what it sets, and the control that sets it.
        public struct Row<Control: HTML.View> {
            public let label: String
            public let control: Control

            public init(_ label: String, @HTML.Builder control: () -> Control) {
                self.label = label
                self.control = control()
            }
        }
    }

    extension HTML.Site.Settings.Row: Sendable where Control: Sendable {}

    extension HTML.Site.Settings.Row: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.span { label }
                control
            }
            .class(HTML.Site.Class.setrow)
        }
    }
#endif
