#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger.Style {
        public struct Pair: Sendable, Hashable {
            public var ink: String
            public var paper: String

            public init(_ ink: String, on paper: String) {
                self.ink = ink
                self.paper = paper
            }
        }
    }

    extension HTML.Page.Ledger.Style.Pair: CustomStringConvertible {
        public var description: String { "\(ink) on \(paper)" }
    }
#endif
