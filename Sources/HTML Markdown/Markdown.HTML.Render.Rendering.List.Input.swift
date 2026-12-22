#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.List {
        public struct Input: Sendable {
            public let isOrdered: Bool
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(isOrdered: Bool, children: [Markdown.HTML.Render.Rendering.Action]) {
                self.isOrdered = isOrdered
                self.children = children
            }
        }
    }
#endif
