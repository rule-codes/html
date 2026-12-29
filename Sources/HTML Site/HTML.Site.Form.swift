#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Form<Content: HTML.View> {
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
        }
    }

    extension HTML.Site.Form: HTML.View {
        public var body: some HTML.View {
            HTML.form {
                for field in fields {
                    field
                }
                content
            }
            .attribute("action", action)
            .attribute("method", method.rawValue)
        }
    }

    extension HTML.Site.Form: Swift.Sendable where Content: Swift.Sendable {}
    extension HTML.Site.Form: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Form: Swift.Hashable where Content: Swift.Hashable {}
#endif
