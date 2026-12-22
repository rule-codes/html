#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Rendering.List {
        public struct Item: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]

            public init(render: @escaping @Sendable (Input) -> [Renderer.Document.Action]) {
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.List.Item {
        private static let frame = Markdown.HTML.Render.Rendering.Frame {
            WHATWG.HTML.ListItem.Element {
                CSS::CSS.Layout.vertical(spacing: .rem(0.5)) {
                    Markdown.HTML.Render.Rendering.Frame.Placeholder()
                }
            }
        }

        public static var `default`: Self {
            .init { input in frame.applying(children: input.children) }
        }
    }
#endif
