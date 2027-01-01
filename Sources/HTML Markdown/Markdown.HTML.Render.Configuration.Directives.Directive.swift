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

        public struct Directive {
            public let name: String
            public let arguments: [Apple.DocC.Directive.Argument]
            public let children: HTML.Erased
            public let trust: Markdown.HTML.Trust

            public init(
                name: String,
                arguments: [Apple.DocC.Directive.Argument],
                children: HTML.Erased,
                trust: Markdown.HTML.Trust = .untrusted
            ) {
                self.name = name
                self.arguments = arguments
                self.children = children
                self.trust = trust
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Directives.Directive {
        public subscript(name: String) -> String? {
            arguments.first(where: { $0.name == name })?.value
        }

        func address(_ value: String?) -> String? {
            value.flatMap { trust.admits(address: $0) ? $0 : nil }
        }
    }
#endif
