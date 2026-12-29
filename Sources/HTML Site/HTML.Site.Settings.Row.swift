#if Site
    public import HTML_CSS

    extension HTML.Site.Settings {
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

    extension HTML.Site.Settings.Row: Swift.Equatable where Control: Swift.Equatable {}
    extension HTML.Site.Settings.Row: Swift.Hashable where Control: Swift.Hashable {}
#endif
