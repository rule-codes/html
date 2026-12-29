#if Layout
    public import CSS
    import Geometry
    import HTML
    public import HTML_CSS
    public import Layout
    import W3C_CSS
    import W3C_CSS_Display
    public import W3C_CSS_Values
    import WHATWG_HTML

    extension HTML.Layout {

        public struct Grid<Content: HTML.View> {

            public var layout: Layout::Layout<W3C.CSS.Length, HTML.Layout>.Grid<Content>.Lazy

            public init(_ layout: Layout::Layout<W3C.CSS.Length, HTML.Layout>.Grid<Content>.Lazy) {
                self.layout = layout
            }
        }
    }

    extension HTML.Layout.Grid: HTML.View {

        public var body: some HTML.View {
            var template = ""
            Self.template(layout.columns, into: &template)
            return WHATWG.HTML.ContentDivision.Element { layout.content }
                .css
                .width(.percent(100))
                .display(.grid)
                .columnGap(W3C.CSS.ColumnGap.length(layout.spacing.column.underlying))
                .rowGap(W3C.CSS.RowGap.length(layout.spacing.row.underlying))
                .inlineStyle("grid-template-columns", template as Swift.String?)
        }
    }

    extension HTML.Layout.Grid {

        static func template(
            _ columns: Layout::Layout<W3C.CSS.Length, HTML.Layout>.Grid<Content>.Lazy.Columns,
            into output: inout Swift.String
        ) {
            switch columns {
            case .count(let n):
                output += "repeat(\(n), minmax(0, 1fr))"

            case .fractions(let values):
                for (index, value) in values.enumerated() {
                    if index > 0 { output += " " }
                    output += "minmax(0, \(value))"
                }

            case .autoFill(let width):
                output += "repeat(auto-fill, minmax(\(width), 1fr))"

            case .autoFit(let width):
                output += "repeat(auto-fit, minmax(\(width), 1fr))"
            }
        }
    }

    extension HTML.Layout.Grid: Swift.Sendable where Content: Swift.Sendable {}
    extension HTML.Layout.Grid: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Layout.Grid: Swift.Hashable where Content: Swift.Hashable {}
#endif
