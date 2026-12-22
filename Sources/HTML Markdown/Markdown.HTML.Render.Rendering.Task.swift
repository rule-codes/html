#if Markdown
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering {
        public struct Task: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Task {
        private static let unchecked = Markdown.HTML.Render.Rendering.capture {
            WHATWG.HTML.Input.Element.checkbox(disabled: .init())
        }

        private static let checked = Markdown.HTML.Render.Rendering.capture {
            WHATWG.HTML.Input.Element.checkbox(checked: .init(), disabled: .init())
        }

        public static var `default`: Self {
            .init { input in input.isChecked ? checked : unchecked }
        }
    }
#endif
