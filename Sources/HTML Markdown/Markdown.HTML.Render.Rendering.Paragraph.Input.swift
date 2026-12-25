#if Markdown
    import CSS_Theming
    import HTML
    import HTML_CSS

    extension Markdown.HTML.Render.Rendering.Paragraph {
        public struct Input: Sendable {
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(children: [Markdown.HTML.Render.Rendering.Action]) {
                self.children = children
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Paragraph.Input: Hashable {}
#endif
