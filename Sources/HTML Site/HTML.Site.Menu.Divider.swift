#if Site
    public import HTML_CSS

    extension HTML.Site.Menu {
        /// The line between two groups of the menu.
        public struct Divider: Sendable, Hashable {
            public init() {}
        }
    }

    extension HTML.Site.Menu.Divider: HTML.View {
        public var body: some HTML.View {
            HTML.hr()
        }
    }
#endif
