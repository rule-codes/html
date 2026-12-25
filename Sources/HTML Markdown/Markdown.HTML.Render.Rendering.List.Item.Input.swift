#if Markdown
    import CSS
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout

    extension Markdown.HTML.Render.Rendering.List.Item {
        public struct Input: Sendable {
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(children: [Markdown.HTML.Render.Rendering.Action]) {
                self.children = children
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.List.Item.Input: Hashable {}
#endif
