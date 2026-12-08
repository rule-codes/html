#if Site
    public import CSS
    public import HTML_CSS

    extension HTML.Site.Frame {
        /// The frame's own custom properties, which a site's sheet may read: the sidebar's width, the
        /// shadow under what floats, and how what moves eases.
        public enum Variable {}
    }

    extension HTML.Site.Frame.Variable {
        public static let side: W3C.CSS.Variable<W3C.CSS.Length> = "site-side"
        public static let pop: W3C.CSS.Variable<W3C.CSS.BoxShadow> = "site-pop"
        public static let ease: W3C.CSS.Variable<W3C.CSS.EasingFunction> = "site-ease"
    }
#endif
