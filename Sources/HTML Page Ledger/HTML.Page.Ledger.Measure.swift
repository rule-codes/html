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
            let floor = Int(entry.ease.rounded())
            return "\(path): \(words) words (budget \(entry.words)), reading ease \(Int(ease.rounded())) (floor \(floor))"
        }
    }
#endif
