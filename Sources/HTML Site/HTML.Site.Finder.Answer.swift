#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Answer<Rows: HTML.View> {
            public let words: String
            public let none: String
            public let rows: Rows

            public init(words: String, none: String, @HTML.Builder rows: () -> Rows) {
                self.words = words
                self.none = none
                self.rows = rows()
            }
        }
    }

    extension HTML.Site.Finder.Answer: Sendable where Rows: Sendable {}

    extension HTML.Site.Finder.Answer: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                rows
                HTML.p { none }.class(HTML.Site.Class.fnone)
            }
            .attribute(HTML.Site.Finder.mark, words)
        }
    }
#endif
