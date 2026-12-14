#if Site
    public import CSS
    public import HTML_CSS

    extension HTML.Site.Frame {
        public enum Variable {}
    }

    extension HTML.Site.Frame.Variable {
        public static let side: W3C.CSS.Variable<W3C.CSS.Length> = "site-side"
        public static let pop: W3C.CSS.Variable<W3C.CSS.BoxShadow> = "site-pop"
        public static let ease: W3C.CSS.Variable<W3C.CSS.EasingFunction> = "site-ease"
        public static let column: W3C.CSS.Variable<W3C.CSS.Length> = "site-column"
        public static let bleed: W3C.CSS.Variable<W3C.CSS.Length> = "site-bleed"
    }
#endif
