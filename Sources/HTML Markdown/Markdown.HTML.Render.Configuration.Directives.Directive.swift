#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Configuration.Directives {

        public struct Directive: Sendable {
            public let name: String
            public let rawArguments: String
            public let arguments: [String: String]
            public let children: WHATWG.HTML.Erased

            public init(
                name: String,
                rawArguments: String,
                arguments: [String: String],
                children: WHATWG.HTML.Erased
            ) {
                self.name = name
                self.rawArguments = rawArguments
                self.arguments = arguments
                self.children = children
            }
        }
    }
#endif
