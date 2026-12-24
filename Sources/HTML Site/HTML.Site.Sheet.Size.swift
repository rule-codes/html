#if Site
    import CSS
    public import HTML

    extension HTML.Site.Sheet {
        public enum Size {
        }
    }

    extension HTML.Site.Sheet.Size {
        public static let caption = 12.0
        public static let note = 13.0
        public static let small = 14.0
        public static let body = 16.0
        public static let lead = 20.0
        public static let title = 24.0
        public static let large = 30.0
        public static let display = 36.0
    }
#endif
