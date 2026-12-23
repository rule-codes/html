#if Site
    import CSS
    public import HTML

    extension HTML.Site.Steps {
        public struct Step: Sendable, Hashable {
            public var title: String
            public var text: String

            public init(_ title: String, text: String) {
                self.title = title
                self.text = text
            }
        }
    }
#endif
