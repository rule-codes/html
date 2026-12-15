#if Site
    public import HTML_CSS

    extension HTML.Site.Fragment {
        public enum Hook {}
    }

    extension HTML.Site.Fragment.Hook {
        public static let name = "data-site-fragment"
        public static let target = "data-site-fragment-target"
        public static let title = "data-site-fragment-title"
        public static let field = "data-site-fragment-field"
        public static let empty = "data-site-fragment-empty"
        public static let failure = "data-site-fragment-failure"
    }
#endif
