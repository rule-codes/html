#if Site
    public import HTML_CSS

    extension HTML.Site.Copy {
        public enum Hook {}
    }

    extension HTML.Site.Copy.Hook {
        public static let name = "data-site-copy"
        public static let text = "data-site-copy-text"
        public static let source = "data-site-copy-source"
        public static let done = "data-site-copy-done"
        public static let milliseconds = "data-site-copy-ms"
    }
#endif
