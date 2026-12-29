#if Site
    public import HTML_CSS

    extension HTML.Site.Settings {
        public struct Section<Rows: HTML.View> {
            public let title: String
            public let text: String?
            public let action: HTML.Site.Link?
            public let rows: Rows

            public init(_ title: String, text: String? = nil, action: HTML.Site.Link? = nil, @HTML.Builder rows: () -> Rows) {
                self.title = title
                self.text = text
                self.action = action
                self.rows = rows()
            }
        }
    }

    extension HTML.Site.Settings.Section where Rows == HTML.Empty {
        public init(_ title: String, text: String? = nil, action: HTML.Site.Link? = nil) {
            self.init(title, text: text, action: action) { HTML.Empty() }
        }
    }

    extension HTML.Site.Settings.Section: Sendable where Rows: Sendable {}

    extension HTML.Site.Settings.Section: HTML.View {
        public var body: some HTML.View {
            HTML.section {
                HTML.h2 { title }
                if let text {
                    HTML.p { text }
                }
                rows
                if let action {
                    HTML.a(href: .init(value: action.address)) { action.label }
                        .class(HTML.Site.Class.setgo)
                }
            }
            .class(HTML.Site.Class.setting)
        }
    }

    extension HTML.Site.Settings.Section: Swift.Equatable where Rows: Swift.Equatable {}
    extension HTML.Site.Settings.Section: Swift.Hashable where Rows: Swift.Hashable {}
#endif
