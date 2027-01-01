#if Markdown
    import CSS_Theming
    import HTML
    import HTML_CSS
    import Product_Macro

    extension Markdown.HTML.Render {

        @Memberwise
        public struct Configuration: Sendable {
            public var directives: Directives = Directives.default
            public var style: Style = Style.default
            public var slugGenerator: Slug = Slug.default
            public var timestamp: Markdown.HTML.Render.Timestamp.Hook = Markdown.HTML.Render.Timestamp.Hook.default
            public var trust: Markdown.HTML.Trust = Markdown.HTML.Trust.untrusted
        }
    }

    extension Markdown.HTML.Render.Configuration {
        public static var `default`: Self {
            .init(
                directives: .default,
                style: .default,
                slugGenerator: .default
            )
        }
    }
#endif
