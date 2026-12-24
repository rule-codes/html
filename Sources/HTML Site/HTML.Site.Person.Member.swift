#if Site
    public import HTML_CSS

    extension HTML.Site.Person {
        public struct Member: Sendable, Hashable {
            public var name: String
            public var picture: String?
            public var account: HTML.Site.Link
            public var exit: Exit

            public init(name: String, picture: String? = nil, account: HTML.Site.Link, exit: Exit) {
                self.name = name
                self.picture = picture
                self.account = account
                self.exit = exit
            }
        }
    }
#endif
