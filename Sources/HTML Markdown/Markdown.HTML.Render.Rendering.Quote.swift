#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Rendering {
        public struct Quote: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Quote {
        public static var `default`: Self {
            .init { input in
                guard let level = input.diagnosticLevel else {
                    let style = input.style.style(input.kind)
                    return Markdown.HTML.Render.Rendering.capture {
                        WHATWG.HTML.BlockQuote.Element {
                            CSS::CSS.Layout.vertical(spacing: .rem(0.5)) {
                                WHATWG.HTML.StrongImportance.Element {
                                    WHATWG.HTML.Text(input.kind)
                                }
                                .css
                                .color(style.borderColor)

                                Markdown.HTML.Render.Rendering.Replay(actions: input.children)
                            }
                        }
                        .css
                        .color(CSS.Color.off.black)
                        .backgroundColor(style.backgroundColor)
                        .border(width: .px(2), style: .solid, color: style.borderColor)
                        .borderRadius(W3C.CSS.BorderRadius.uniform(.px(6)))
                        .margin(W3C.CSS.Margin.sides(vertical: .rem(0.5), horizontal: .zero))
                        .padding(W3C.CSS.Padding.sides(vertical: .rem(1), horizontal: .rem(1.5)))
                    }
                }
                return Markdown.HTML.Render.Rendering.capture {
                    Markdown.HTML.Render.Diagnostic(level: level) {
                        Markdown.HTML.Render.Rendering.Replay(actions: input.children)
                    }
                    .css
                    .paddingLeft(W3C.CSS.PaddingLeft.rem(1))
                    .paddingRight(W3C.CSS.PaddingRight.rem(1))
                }
            }
        }
    }
#endif
