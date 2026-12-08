#if CSS
    import CSS

    extension HTML.Site.Sheet {
        /// The one scale of text sizes, in pixels. Every size a site's sheet sets is one of these.
        public enum Size {
            public static let caption = 12.0
            public static let note = 13.0
            public static let small = 14.0
            public static let body = 16.0
            public static let lead = 20.0
            public static let title = 24.0
            public static let large = 30.0
            public static let display = 36.0
        }
    }
#endif
