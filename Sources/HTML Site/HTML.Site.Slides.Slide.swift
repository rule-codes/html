#if Site
    public import HTML_CSS
    public import Highlighting

    extension HTML.Site.Slides {
        public struct Slide: Sendable, Hashable {
            public let title: String
            public let address: String
            public let code: String
            public let lines: [[Highlighting.Token]]?

            public init(_ title: String, to address: String, code: String, lines: [[Highlighting.Token]]? = nil) {
                self.title = title
                self.address = address
                self.code = code
                self.lines = lines
            }
        }
    }
#endif
