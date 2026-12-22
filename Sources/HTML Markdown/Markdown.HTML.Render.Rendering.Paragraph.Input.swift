#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Paragraph {
        public struct Input: Sendable {
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(children: [Markdown.HTML.Render.Rendering.Action]) {
                self.children = children
            }
        }
    }
#endif
