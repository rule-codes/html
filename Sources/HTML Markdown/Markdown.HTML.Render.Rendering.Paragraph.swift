#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering {
        public struct Paragraph: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Paragraph {
        private static let frame = Markdown.HTML.Render.Rendering.Frame {
            WHATWG.HTML.Paragraph.Element {
                Markdown.HTML.Render.Rendering.Frame.Placeholder()
            }
            .css
            .lineHeight(1.5)
            .padding(W3C.CSS.Padding.zero)
            .margin(W3C.CSS.Margin.zero)
        }

        public static var `default`: Self {
            .init { input in frame.applying(children: input.children) }
        }
    }
#endif
