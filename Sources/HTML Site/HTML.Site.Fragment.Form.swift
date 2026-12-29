#if Site
    public import HTML_CSS

    extension HTML.Site.Fragment {
        public struct Form<Fields: HTML.View> {
            public let action: String
            public let fragment: HTML.Site.Fragment
            public let fields: Fields

            public init(action: String, _ fragment: HTML.Site.Fragment, @HTML.Builder fields: () -> Fields) {
                self.action = action
                self.fragment = fragment
                self.fields = fields()
            }
        }
    }

    extension HTML.Site.Fragment.Form: Sendable where Fields: Sendable {}

    extension HTML.Site.Fragment.Form: HTML.View {
        public var body: some HTML.View {
            HTML.form { fields }
                .attribute("method", "get")
                .attribute("action", action)
                .attribute(HTML.Site.Fragment.Hook.name, fragment.name)
                .attribute(HTML.Site.Fragment.Hook.target, fragment.target)
                .attribute(HTML.Site.Fragment.Hook.title, fragment.title?.pattern)
                .attribute(HTML.Site.Fragment.Hook.field, fragment.title?.field)
                .attribute(HTML.Site.Fragment.Hook.empty, fragment.title?.empty)
                .attribute(HTML.Site.Fragment.Hook.failure, fragment.failure)
            HTML.script { HTML.Site.Fragment.Script.source }
        }
    }

    extension HTML.Site.Fragment.Form: Swift.Equatable where Fields: Swift.Equatable {}
    extension HTML.Site.Fragment.Form: Swift.Hashable where Fields: Swift.Hashable {}
#endif
