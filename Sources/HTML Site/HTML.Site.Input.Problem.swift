#if Site
    import CSS
    public import HTML

    extension HTML.Site.Input {
        public struct Problem: Sendable, Hashable {
            public var text: String
            public var prefix: String

            public init(_ text: String, prefix: String) {
                self.text = text
                self.prefix = prefix
            }
        }
    }
#endif
