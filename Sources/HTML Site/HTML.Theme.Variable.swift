#if Site
    public import CSS
    public import HTML

    extension HTML.Theme {
        public enum Variable {}
    }

    extension HTML.Theme.Variable {
        public typealias Color = W3C.CSS.Variable<W3C.CSS.Color>

        public static let page: Color = "page"
        public static let surface: Color = "surface"
        public static let deep: Color = "deep"
        public static let raised: Color = "raised"
        public static let ink: Color = "ink"
        public static let soft: Color = "soft"
        public static let faint: Color = "faint"
        public static let line: Color = "line"
        public static let onInk: Color = "on-ink"
        public static let accent: Color = "accent"
        public static let focus: Color = "focus"
        public static let ok: Color = "ok"
        public static let warn: Color = "warn"
        public static let danger: Color = "danger"
    }
#endif
