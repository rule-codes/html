#if CSS
    import CSS

    extension HTML.Site.Sheet {
        /// The one set of corners, in pixels: a small mark, a control or field, a card, a large panel, and the pill
        /// of a button or chip. A tile's corner is a share of its side, in percent.
        public enum Corner {
            public static let small = 8.0
            public static let control = 12.0
            public static let card = 16.0
            public static let panel = 24.0
            public static let pill = 999.0
            public static let tile = 26.0
        }
    }
#endif
