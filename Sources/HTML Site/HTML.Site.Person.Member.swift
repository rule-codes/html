#if Site
    public import HTML_CSS

    extension HTML.Site.Person {
        /// A signed-in person: the name the header shows, the way to the account and the way out.
        public struct Member: Sendable, Hashable {
            public var name: String
            public var account: HTML.Site.Link
            public var exit: Exit

            public init(name: String, account: HTML.Site.Link, exit: Exit) {
                self.name = name
                self.account = account
                self.exit = exit
            }
        }
    }
#endif
