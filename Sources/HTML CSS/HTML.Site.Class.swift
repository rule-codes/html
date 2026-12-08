#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// The class names the site's style sheet styles.
        public enum Class {}
    }

    extension HTML.Site.Class {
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
        public static let chips: HTML.Class.Name = "site-chips"
    }

    extension HTML.Site.Class {
        public static let shell: HTML.Class.Name = "site-shell"
        public static let side: HTML.Class.Name = "site-side"
        public static let brand: HTML.Class.Name = "site-brand"
        public static let icon: HTML.Class.Name = "site-icon"
        public static let rows: HTML.Class.Name = "site-rows"
        public static let row: HTML.Class.Name = "site-row"
        public static let on: HTML.Class.Name = "site-on"
        public static let foot: HTML.Class.Name = "site-foot"
        public static let account: HTML.Class.Name = "site-account"
        public static let avatar: HTML.Class.Name = "site-avatar"
        public static let pill: HTML.Class.Name = "site-pill"
        public static let menu: HTML.Class.Name = "site-menu"
        public static let who: HTML.Class.Name = "site-who"
        public static let out: HTML.Class.Name = "site-out"
        public static let scrim: HTML.Class.Name = "site-scrim"
        /// In the sidebar's head: the mark's drawing, and its name beside it.
        public static let logo: HTML.Class.Name = "site-logo"
        public static let word: HTML.Class.Name = "site-word"
        /// The name of a control that shows a glyph alone.
        public static let tip: HTML.Class.Name = "site-tip"
        /// A row that shows in the rail alone.
        public static let trail: HTML.Class.Name = "site-trail"
        /// A group of rows under the places, which does not scroll.
        public static let group: HTML.Class.Name = "site-group"
        /// In the person's menu: the choices, a list that folds open, and what it holds.
        public static let prefs: HTML.Class.Name = "site-prefs"
        public static let themes: HTML.Class.Name = "site-themes"
        public static let help: HTML.Class.Name = "site-help"
        public static let sub: HTML.Class.Name = "site-sub"
        /// On the root: the sidebar is opening from the rail.
        public static let opening: HTML.Class.Name = "site-opening"
        public static let page: HTML.Class.Name = "site-page"
        public static let bar: HTML.Class.Name = "site-bar"
        public static let burger: HTML.Class.Name = "site-burger"
        public static let mark: HTML.Class.Name = "site-mark"
        public static let main: HTML.Class.Name = "site-main"
        public static let footer: HTML.Class.Name = "site-footer"
        public static let wide: HTML.Class.Name = "site-wide"
        /// On the root: the reader collapsed the sidebar to a rail.
        public static let sideless: HTML.Class.Name = "site-sideless"
        /// On the shell: the drawer is open.
        public static let sided: HTML.Class.Name = "site-sided"
        /// On the root: the page has been drawn once, so what moves may move.
        public static let settled: HTML.Class.Name = "site-settled"
    }
#endif
