#if Markdown
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Code {
        public struct Inline: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Code.Inline {

        private static let frame = Markdown.HTML.Render.Rendering.Frame {
            WHATWG.HTML.Code.Element {
                Markdown.HTML.Render.Rendering.Frame.Placeholder()
            }
        }

        public static var `default`: Self {
            .init { input in frame.applying(children: [.text(input.code)]) }
        }
    }
#endif
