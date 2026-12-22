#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Rendering.List.Item {
        public struct Input: Sendable {
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(children: [Markdown.HTML.Render.Rendering.Action]) {
                self.children = children
            }
        }
    }
#endif
