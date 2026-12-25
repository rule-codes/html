#if Markdown
    import HTML
    import HTML_CSS

    extension Markdown.HTML.Render.Rendering.Link {
        public struct Input: Sendable {
            public let destination: String?
            public let title: String?
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(destination: String?, title: String?, children: [Markdown.HTML.Render.Rendering.Action]) {
                self.destination = destination
                self.title = title
                self.children = children
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Link.Input: Hashable {}
#endif
