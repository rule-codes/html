#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Labels: Sendable, Hashable {
            public var name: String
            public var placeholder: String
            public var close: String
            public var move: String
            public var open: String
            public var shut: String

            public init(name: String, placeholder: String, close: String, move: String, open: String, shut: String) {
                self.name = name
                self.placeholder = placeholder
                self.close = close
                self.move = move
                self.open = open
                self.shut = shut
            }
        }
    }
#endif
