#if Ledger
    public import Cardinal
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public struct Entry: Sendable, Hashable {
            public var words: Cardinal
            public var ease: Double
            public var evidence: Evidence

            public init(words: Cardinal, ease: Double, evidence: Evidence = .unasked) {
                self.words = words
                self.ease = ease
                self.evidence = evidence
            }
        }
    }
#endif
