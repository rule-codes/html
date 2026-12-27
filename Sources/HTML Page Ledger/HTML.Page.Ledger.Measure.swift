#if Ledger
    public import Cardinal
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public struct Measure: Sendable, Hashable {
            public let path: Path
            public let words: Cardinal
            public let ease: Double
            public let entry: HTML.Page.Ledger.Entry
        }
    }

    extension HTML.Page.Ledger.Measure: CustomStringConvertible {
        public var description: String {
            "\(path): \(words) words (budget \(entry.words)), reading ease \(ease.whole) (floor \(entry.ease.whole))"
        }
    }
#endif
