#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Break {
        public struct Thematic: Sendable {
            public var render: @Sendable () -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable () -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Break.Thematic {
        private static let cached = Markdown.HTML.Render.Rendering.capture {
            WHATWG.HTML.ContentDivision.Element {
                WHATWG.HTML.ThematicBreak.Element()
                    .css
                    .borderRight(W3C.CSS.BorderRight.none)
                    .borderBottom(W3C.CSS.BorderBottom.none)
                    .borderLeft(W3C.CSS.BorderLeft.none)
                    .borderTop(.init(width: .px(1), style: .solid, color: .gray500))
                    .margin(W3C.CSS.Margin.sides(vertical: .zero, horizontal: .percent(30)))
            }
            .css
            .marginTop(W3C.CSS.MarginTop.rem(1))
            .marginBottom(W3C.CSS.MarginBottom.rem(2))
        }

        public static var `default`: Self {
            .init { cached }
        }
    }
#endif
