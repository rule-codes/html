#if Site
    import CSS
    public import HTML

    extension HTML.Site.Sheet {
        public enum Corner {
        }
    }

    extension HTML.Site.Sheet.Corner {
        public static let small = 8.0
        public static let control = 12.0
        public static let card = 16.0
        public static let panel = 24.0
        public static let pill = 999.0
        public static let tile = 26.0
    }
#endif
