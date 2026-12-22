#if Markdown
    extension Markdown.HTML.Render.Rendering.Text {
        public struct Input: Sendable {
            public let text: String

            public init(text: String) {
                self.text = text
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Text.Input: Swift.Equatable {}
    extension Markdown.HTML.Render.Rendering.Text.Input: Swift.Hashable {}
#endif
