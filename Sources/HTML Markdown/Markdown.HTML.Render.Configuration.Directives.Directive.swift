#if Markdown
    public import Apple
    public import Apple_DocC
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout

    extension Markdown.HTML.Render.Configuration.Directives {

        public struct Directive: Sendable {
            public let name: String
            public let arguments: [Apple.DocC.Directive.Argument]
            public let children: HTML.Erased

            public init(
                name: String,
                arguments: [Apple.DocC.Directive.Argument],
                children: HTML.Erased
            ) {
                self.name = name
                self.arguments = arguments
                self.children = children
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Directives.Directive {
        public subscript(name: String) -> String? {
            arguments.first(where: { $0.name == name })?.value
        }
    }
#endif
