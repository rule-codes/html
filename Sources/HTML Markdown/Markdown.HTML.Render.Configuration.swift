#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render {

        public struct Configuration: Sendable {
            public var directives: Directives
            public var style: Style
            public var slugGenerator: Slug
            public var timestamp: Markdown.HTML.Render.Timestamp.Hook

            public init(
                directives: Directives = .default,
                style: Style = .default,
                slugGenerator: Slug = .default,
                timestamp: Markdown.HTML.Render.Timestamp.Hook = .default
            ) {
                self.directives = directives
                self.style = style
                self.slugGenerator = slugGenerator
                self.timestamp = timestamp
            }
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
