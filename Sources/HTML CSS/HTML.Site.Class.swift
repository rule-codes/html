#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// The class names the site's style sheet styles.
        public enum Class {}
    }

    extension HTML.Site.Class {
        public static let header: HTML.Class.Name = "site-header"
        public static let main: HTML.Class.Name = "site-main"
        public static let footer: HTML.Class.Name = "site-footer"
        public static let wide: HTML.Class.Name = "site-wide"
        public static let mark: HTML.Class.Name = "site-mark"
        public static let person: HTML.Class.Name = "site-person"
        public static let table: HTML.Class.Name = "site-table"
        public static let code: HTML.Class.Name = "site-code"
        public static let lead: HTML.Class.Name = "site-lead"
        public static let soft: HTML.Class.Name = "site-soft"
        public static let action: HTML.Class.Name = "site-action"
        public static let quiet: HTML.Class.Name = "site-quiet"
        public static let cards: HTML.Class.Name = "site-cards"
        public static let card: HTML.Class.Name = "site-card"
        public static let note: HTML.Class.Name = "site-note"
        public static let number: HTML.Class.Name = "site-number"
        public static let field: HTML.Class.Name = "site-field"
    }
#endif
