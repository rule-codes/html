#if Markdown
    import CSS_Theming
    import HTML
    import HTML_CSS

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

    extension Markdown.HTML.Render.Rendering.List.Input: Hashable {}
#endif
