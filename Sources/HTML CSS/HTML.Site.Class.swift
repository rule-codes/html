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
        public static let copy: HTML.Class.Name = "site-copy"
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
    extension HTML.Site.Class {
        /// The finder: the dialog, its field's form, its button that closes it, its list and the keys at its foot.
        public static let finder: HTML.Class.Name = "site-finder"
        public static let fhead: HTML.Class.Name = "site-fhead"
        public static let fclose: HTML.Class.Name = "site-fclose"
        public static let fbody: HTML.Class.Name = "site-fbody"
        public static let fkeys: HTML.Class.Name = "site-fkeys"
        /// The finder's list: the start, the results, what they say when nothing matches, a group, an option,
        /// a heading, a row of pills, a pill, and the tile that holds a drawing.
        public static let fstart: HTML.Class.Name = "site-fstart"
        public static let fresults: HTML.Class.Name = "site-fresults"
        public static let fnone: HTML.Class.Name = "site-fnone"
        public static let fgroup: HTML.Class.Name = "site-fgroup"
        public static let fopt: HTML.Class.Name = "site-fopt"
        public static let fhd: HTML.Class.Name = "site-fhd"
        public static let fpills: HTML.Class.Name = "site-fpills"
        public static let fpill: HTML.Class.Name = "site-fpill"
        public static let fart: HTML.Class.Name = "site-fart"
        public static let fglyph: HTML.Class.Name = "site-fglyph"
    }

    extension HTML.Site.Class {
        /// The settings page: the page, its head, a section, a row and the way elsewhere at a section's end.
        public static let settings: HTML.Class.Name = "site-settings"
        public static let sethead: HTML.Class.Name = "site-sethead"
        public static let setting: HTML.Class.Name = "site-setting"
        public static let setrow: HTML.Class.Name = "site-setrow"
        public static let setgo: HTML.Class.Name = "site-setgo"
    }

    extension HTML.Site.Class {
        /// A policy: the line above its title, the line that says its version, and the whole of it.
        public static let kicker: HTML.Class.Name = "site-kicker"
        public static let version: HTML.Class.Name = "site-version"
        public static let legal: HTML.Class.Name = "site-legal"
        /// A notice, and whether it says that something was done or what went wrong.
        public static let notice: HTML.Class.Name = "site-notice"
        public static let done: HTML.Class.Name = "site-done"
        public static let problem: HTML.Class.Name = "site-problem"
        /// The row of links to the page in each language.
        public static let languages: HTML.Class.Name = "site-languages"
        /// A field of a form: the whole, one with a problem, its hint, its problem, what is read only to a screen
        /// reader, the input, an input of digits and one in a typewriter face.
        public static let input: HTML.Class.Name = "site-input"
        public static let wrong: HTML.Class.Name = "site-wrong"
        public static let hint: HTML.Class.Name = "site-hint"
        public static let error: HTML.Class.Name = "site-error"
        public static let unseen: HTML.Class.Name = "site-unseen"
        public static let entry: HTML.Class.Name = "site-entry"
        public static let digits: HTML.Class.Name = "site-digits"
        public static let typed: HTML.Class.Name = "site-typed"
        /// A listing: the list, a row, its headline with its title and its facts, the mark that it opens, what
        /// it opens to, and its row of buttons.
        public static let listing: HTML.Class.Name = "site-listing"
        public static let item: HTML.Class.Name = "site-item"
        public static let headline: HTML.Class.Name = "site-headline"
        public static let heading: HTML.Class.Name = "site-heading"
        public static let facts: HTML.Class.Name = "site-facts"
        public static let more: HTML.Class.Name = "site-more"
        public static let opened: HTML.Class.Name = "site-opened"
        public static let actions: HTML.Class.Name = "site-actions"
        /// How many a chip's list holds.
        public static let count: HTML.Class.Name = "site-count"
    }
#endif
