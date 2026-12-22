#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Rendering {
        public struct Image: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Image {
        public static var `default`: Self {
            .init { input in
                guard let source = input.source else { return [] }
                return Markdown.HTML.Render.Rendering.capture {
                    CSS::CSS.Layout.vertical(alignment: .center) {
                        WHATWG.HTML.Anchor.Element(href: .init(value: source)) {
                            WHATWG.HTML.Image.Element(
                                src: .init(value: source),
                                alt: .init(value: input.alt ?? "")
                            )
                            .css
                            .marginTop(W3C.CSS.MarginTop.zero)
                            .marginBottom(W3C.CSS.MarginBottom.zero)
                            .marginLeft(W3C.CSS.MarginLeft.rem(1))
                            .marginRight(W3C.CSS.MarginRight.rem(1))
                            .borderRadius(W3C.CSS.BorderRadius.uniform(.px(6)))
                        }
                    }
                }
            }
        }
    }
#endif
