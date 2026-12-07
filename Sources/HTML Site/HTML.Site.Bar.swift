#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// The navigation bar above a page on a narrow screen: the button that opens the sidebar, the
        /// mark that leads home, and one link at its end.
        public struct Bar: Sendable, Hashable {
            public var mark: HTML.Site.Link
            public var open: String
            public var trailing: HTML.Site.Link?

            public init(mark: HTML.Site.Link, open: String, trailing: HTML.Site.Link? = nil) {
                self.mark = mark
                self.open = open
                self.trailing = trailing
            }
        }
    }

    extension HTML.Site.Bar {
        /// The bar that belongs to `sidebar`: its mark, its name on the button, and at the end the way
        /// to sign in for a guest or the way to the account for a member.
        public init(_ sidebar: HTML.Site.Sidebar) {
            let trailing: HTML.Site.Link? =
                switch sidebar.person {
                case .guest(let entrance): entrance
                case .member(let member): member.account
                case nil: nil
                }
            self.init(mark: sidebar.mark, open: sidebar.labels.name, trailing: trailing)
        }
    }
#endif
