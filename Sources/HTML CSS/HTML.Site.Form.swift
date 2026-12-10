#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A typed HTML form with an explicit HTTP method, action target, optional hidden fields, and body.
        public struct Form<Content: HTML.View>: HTML.View {
            public enum Method: String, Sendable, Hashable {
                case get
                case post
            }

            public var action: String
            public var method: Method
            public var fields: [HTML.Site.Field]
            public var content: Content

            public init(
                action: String,
                method: Method = .post,
                fields: [HTML.Site.Field] = [],
                @HTML.Builder content: () -> Content
            ) {
                self.action = action
                self.method = method
                self.fields = fields
                self.content = content()
            }

            public var body: some HTML.View {
                HTML.Tag.Element(tag: "form") {
                    for field in fields {
                        field
                    }
                    content
                }
                .attribute("action", action)
                .attribute("method", method.rawValue)
            }
        }

        /// A typed submit button for an `HTML.Site.Form`.
        public struct Submit: HTML.View, Sendable, Hashable {
            public var label: String
            public var name: String?
            public var value: String?

            public init(_ label: String, name: String? = nil, value: String? = nil) {
                self.label = label
                self.name = name
                self.value = value
            }

            public var body: some HTML.View {
                HTML.Tag.Element(for: HTML.Button.Element.self) { label }
                    .attribute("type", "submit")
                    .attribute("name", name)
                    .attribute("value", value)
            }
        }
    }
#endif
