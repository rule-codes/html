#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        /// What the list shows once something is typed: its groups, and what it says when none holds a match.
        public struct Results<Groups: HTML.View> {
            public let none: String
            public let groups: Groups

            public init(none: String, @HTML.Builder groups: () -> Groups) {
                self.none = none
                self.groups = groups()
            }
        }
    }

    extension HTML.Site.Finder.Results: Sendable where Groups: Sendable {}

    extension HTML.Site.Finder.Results: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                groups
                HTML.p { none }.class(HTML.Site.Class.fnone).attribute("hidden", "")
            }
            .class(HTML.Site.Class.fresults)
            .attribute("hidden", "")
        }
    }
#endif
