#if Markdown
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Break {
        public struct Line: Sendable {
            public var render: @Sendable () -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable () -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Break.Line {
        private static let cached = Markdown.HTML.Render.Rendering.capture { WHATWG.HTML.BR.Element() }

        public static var `default`: Self {
            .init { cached }
        }
    }
#endif
