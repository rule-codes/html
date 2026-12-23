#if Markdown
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Emphasis {
        public struct Input: Sendable {
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(children: [Markdown.HTML.Render.Rendering.Action]) {
                self.children = children
            }
        }
    }
#endif
