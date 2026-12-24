#if Layout
    import Axis
    public import CSS
    import Geometry
    import HTML
    public import HTML_CSS
    public import Layout
    import W3C_CSS
    public import W3C_CSS_Values
    import WHATWG_HTML

    extension HTML {

        @frozen public enum Layout {}
    }

    extension HTML.Layout {

        public static func vertical<Content: HTML.View>(
            alignment: Layout::Layout.Cross.Alignment = .fill,
            spacing: W3C.CSS.Length = .rem(1),
            @HTML.Builder content: () -> Content
        ) -> Stack<Content> {
            Stack(.init(axis: .secondary, spacing: .init(.init(spacing)), alignment: alignment, content: content()))
        }

        public static func horizontal<Content: HTML.View>(
            alignment: Layout::Layout.Cross.Alignment = .fill,
            spacing: W3C.CSS.Length = .rem(1),
            @HTML.Builder content: () -> Content
        ) -> Stack<Content> {
            Stack(.init(axis: .primary, spacing: .init(.init(spacing)), alignment: alignment, content: content()))
        }

        public static func grid<Content: HTML.View>(
            columns: Layout::Layout<W3C.CSS.Length, Self>.Grid<Content>.Lazy.Columns,
            spacing: W3C.CSS.Length = .zero,
            @HTML.Builder content: () -> Content
        ) -> Grid<Content> {
            Grid(.init(columns: columns, spacing: .init(.init(spacing)), content: content()))
        }
    }
#endif
