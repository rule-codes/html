#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Answer<Rows: HTML.View> {
            public let words: String
            public let none: String
            public let line: String?
            public let rows: Rows

            public init(words: String, none: String, line: String? = nil, @HTML.Builder rows: () -> Rows) {
                self.words = words
                self.none = none
                self.line = line
                self.rows = rows()
            }
        }
    }

    extension HTML.Site.Finder.Answer: Sendable where Rows: Sendable {}

    extension HTML.Site.Finder.Answer: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                if let line {
                    HTML.p { line }.class(HTML.Site.Class.fline)
                }
                rows
                if line == nil {
                    HTML.p { none }.class(HTML.Site.Class.fnone)
                }
            }
            .attribute(HTML.Site.Finder.mark, words)
        }
    }

    extension HTML.Site.Finder.Answer: Swift.Equatable where Rows: Swift.Equatable {}
    extension HTML.Site.Finder.Answer: Swift.Hashable where Rows: Swift.Hashable {}
#endif
