#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering {
        public struct List: Sendable {
            public var render: @Sendable (Input) -> [Renderer.Document.Action]
            public var item: Item

            public init(
                item: Item = .default,
                render: @escaping @Sendable (Input) -> [Renderer.Document.Action]
            ) {
                self.item = item
                self.render = render
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.List {
        private static let orderedFrame = Markdown.HTML.Render.Rendering.Frame {
            WHATWG.HTML.OrderedList.Element {
                Markdown.HTML.Render.Rendering.Frame.Placeholder()
            }
            .css
            .display(W3C.CSS.Display.flex)
            .flexDirection(W3C.CSS.FlexDirection.column)
            .rowGap(W3C.CSS.RowGap.length(.rem(0.5)))
        }

        private static let unorderedFrame = Markdown.HTML.Render.Rendering.Frame {
            WHATWG.HTML.UnorderedList.Element {
                Markdown.HTML.Render.Rendering.Frame.Placeholder()
            }
            .css
            .display(W3C.CSS.Display.flex)
            .flexDirection(W3C.CSS.FlexDirection.column)
            .rowGap(W3C.CSS.RowGap.length(.rem(0.5)))
            .marginTop(W3C.CSS.MarginTop.zero)
            .marginBottom(W3C.CSS.MarginBottom.zero)
        }

        public static var `default`: Self {
            .init { input in
                (input.isOrdered ? orderedFrame : unorderedFrame).applying(children: input.children)
            }
        }
    }
#endif
