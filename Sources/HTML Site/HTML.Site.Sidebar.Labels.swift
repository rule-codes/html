#if Site
    public import HTML_CSS

    extension HTML.Site.Sidebar {
        public struct Labels: Sendable, Hashable {
            public var name: String
            public var toggle: String
            public var close: String
            public var account: String
            public var guest: String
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
