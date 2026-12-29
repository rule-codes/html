#if Layout
    import Axis
    public import CSS
    import Geometry
    import HTML
    public import HTML_CSS
    public import Layout
    import W3C_CSS
    import W3C_CSS_Display
    import W3C_CSS_Flexbox
    public import W3C_CSS_Values
    import WHATWG_HTML

    extension HTML.Layout {

        public struct Stack<Content: HTML.View> {

            public var layout: Layout::Layout<W3C.CSS.Length, HTML.Layout>.Stack<Content>

            public init(_ layout: Layout::Layout<W3C.CSS.Length, HTML.Layout>.Stack<Content>) {
                self.layout = layout
            }
        }
    }

    extension HTML.Layout.Stack: HTML.View {

        public var body: some HTML.View {
            let gap: W3C.CSS.Length = layout.spacing.value == .zero ? .zero : layout.spacing.value
            if layout.axis == .primary {
                WHATWG.HTML.ContentDivision.Element { layout.content }
                    .css
                    .alignItems(W3C.CSS.AlignItems(layout.alignment))
                    .display(W3C.CSS.Display.flex)
                    .flexDirection(W3C.CSS.FlexDirection.row)
                    .maxHeight(W3C.CSS.MaxHeight.percentage(100))
                    .columnGap(W3C.CSS.ColumnGap.length(gap))
            } else {
                WHATWG.HTML.ContentDivision.Element { layout.content }
                    .css
                    .alignItems(W3C.CSS.AlignItems(layout.alignment))
                    .display(W3C.CSS.Display.flex)
                    .flexDirection(W3C.CSS.FlexDirection.column)
                    .maxWidth(W3C.CSS.MaxWidth.percentage(100))
                    .rowGap(W3C.CSS.RowGap.length(gap))
            }
        }
    }

    extension HTML.Layout.Stack: Swift.Sendable where Content: Swift.Sendable {}
    extension HTML.Layout.Stack: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Layout.Stack: Swift.Hashable where Content: Swift.Hashable {}
#endif
