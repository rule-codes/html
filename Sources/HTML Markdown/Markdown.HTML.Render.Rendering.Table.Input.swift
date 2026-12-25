#if Markdown
    import HTML

    extension Markdown.HTML.Render.Rendering.Table {
        public struct Input: Sendable {
            public let head: [Markdown.HTML.Render.Rendering.Action]
            public let body: [Markdown.HTML.Render.Rendering.Action]
            public let hasHead: Bool
            public let hasBody: Bool

            public init(
                head: [Markdown.HTML.Render.Rendering.Action],
                body: [Markdown.HTML.Render.Rendering.Action],
                hasHead: Bool,
                hasBody: Bool
            ) {
                self.head = head
                self.body = body
                self.hasHead = hasHead
                self.hasBody = hasBody
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Table.Input: Hashable {}
#endif
