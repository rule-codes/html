#if Site
    public import HTML_CSS

    extension HTML.Site {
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
