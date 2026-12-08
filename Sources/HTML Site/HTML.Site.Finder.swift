#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// The finder: a dialog that Command or Control and K opens on every page, with a field that finds as it
        /// is typed in, over a list the page fetches once from `source`.
        ///
        /// The field is also a form: without the script, or with Return before a choice, it asks `action` with
        /// what was typed as `field`, and with `kept`. The site serves the list at `source`, an address that changes
        /// whenever the list does, so it may be kept for good. The list is drawn with the finder's parts: a
        /// start, shown before anything is typed, and the results, groups of options.
        public struct Finder: Sendable, Hashable {
            public var action: String
            public var field: String
            public var value: String
            public var kept: [HTML.Site.Field]
            public var source: String
            public var labels: Labels

            public init(action: String, field: String = "q", value: String = "", kept: [HTML.Site.Field] = [], source: String, labels: Labels) {
                self.action = action
                self.field = field
                self.value = value
                self.kept = kept
                self.source = source
                self.labels = labels
            }
        }
    }

    extension HTML.Site.Finder {
        /// The finder's dialog.
        public static let id = "site-finder"
        /// The attribute a control carries that opens the finder.
        public static let hook = "data-site-finder"
        /// The keys that open the finder, as a control shows them.
        public static let keys = "⌘K"
    }
#endif
