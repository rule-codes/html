#if Markdown
    import CSS_HTML_Render
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering {
        public struct Link: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Link {
        public static var `default`: Self {
            .init { input in
                Markdown.HTML.Render.Rendering.capture {
                    WHATWG.HTML.Anchor.Element(href: .init(input.destination ?? "#")) {
                        Markdown.HTML.Render.Rendering.Replay(actions: input.children)
                    }
                    .attribute(WHATWG.HTML.Title.Element.tag, input.title)
                }
            }
        }
    }
#endif
