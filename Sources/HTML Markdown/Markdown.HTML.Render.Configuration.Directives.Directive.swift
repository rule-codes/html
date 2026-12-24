#if Markdown
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout

    extension Markdown.HTML.Render.Configuration.Directives {

        public struct Directive: Sendable {
            public let name: String
            public let rawArguments: String
            public let arguments: [String: String]
            public let children: HTML.Erased

            public init(
                name: String,
                rawArguments: String,
                arguments: [String: String],
                children: HTML.Erased
            ) {
                self.name = name
                self.rawArguments = rawArguments
                self.arguments = arguments
                self.children = children
            }
        }
    }
#endif
