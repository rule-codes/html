#if Site
    public import HTML_CSS

    extension HTML.Site.Sidebar {
        /// The words the sidebar says besides its links, in the page's language.
        public struct Labels: Sendable, Hashable {
            /// What the sidebar is called, and what the navigation bar's button that opens it says.
            public var name: String
            /// What the button that collapses and opens the sidebar says.
            public var toggle: String
            /// What the area behind an open drawer says: it closes the drawer.
            public var close: String
            /// What the button that opens the person's menu says.
            public var account: String
            /// The name shown for a person who is not signed in.
            public var guest: String
            /// The line under that name.
            public var absent: String

            public init(name: String, toggle: String, close: String, account: String, guest: String, absent: String) {
                self.name = name
                self.toggle = toggle
                self.close = close
                self.account = account
                self.guest = guest
                self.absent = absent
            }
        }
    }
#endif
