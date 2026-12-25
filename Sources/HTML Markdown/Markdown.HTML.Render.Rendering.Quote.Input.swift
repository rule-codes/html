#if Markdown
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout
    import Product_Macro

    extension Markdown.HTML.Render.Rendering.Quote {
        @Memberwise
        public struct Input: Sendable {
            public let kind: String
            public let children: [Markdown.HTML.Render.Rendering.Action]
            public let isDiagnostic: Bool
            public let diagnosticLevel: Markdown.HTML.Render.Diagnostic.Level?
            @Default(Markdown.HTML.Render.Configuration.Style.Quote.default)
            public let style: Markdown.HTML.Render.Configuration.Style.Quote
        }
    }
#endif
