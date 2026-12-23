#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Rendering.Quote {
        public struct Input: Sendable {
            public let kind: String
            public let children: [Markdown.HTML.Render.Rendering.Action]
            public let isDiagnostic: Bool
            public let diagnosticLevel: Markdown.HTML.Render.Diagnostic.Level?
            public let style: Markdown.HTML.Render.Configuration.Style.Quote

            public init(
                kind: String,
                children: [Markdown.HTML.Render.Rendering.Action],
                isDiagnostic: Bool,
                diagnosticLevel: Markdown.HTML.Render.Diagnostic.Level?,
                style: Markdown.HTML.Render.Configuration.Style.Quote = .default
            ) {
                self.kind = kind
                self.children = children
                self.isDiagnostic = isDiagnostic
                self.diagnosticLevel = diagnosticLevel
                self.style = style
            }
        }
    }
#endif
