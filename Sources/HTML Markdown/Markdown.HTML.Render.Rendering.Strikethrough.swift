#if Markdown
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering {
        public struct Strikethrough: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Strikethrough {
        private static let frame = Markdown.HTML.Render.Rendering.Frame {
            WHATWG.HTML.Strikethrough.Element {
                Markdown.HTML.Render.Rendering.Frame.Placeholder()
            }
        }

        public static var `default`: Self {
            .init { input in frame.applying(children: input.children) }
        }
    }
#endif
