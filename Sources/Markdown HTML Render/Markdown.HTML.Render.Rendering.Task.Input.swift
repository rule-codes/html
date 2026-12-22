#if Markdown
    extension Markdown.HTML.Render.Rendering.Task {
        public struct Input: Sendable {
            public let isChecked: Bool

            public init(isChecked: Bool) {
                self.isChecked = isChecked
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Task.Input: Swift.Equatable {}
    extension Markdown.HTML.Render.Rendering.Task.Input: Swift.Hashable {}
#endif
