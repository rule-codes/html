#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        /// Cards side by side, each with a piece of code where a video site shows a still.
        public struct Gallery: Sendable, Hashable {
            public let cards: [Card]

            public init(_ cards: [Card]) {
                self.cards = cards
            }
        }
    }

    extension HTML.Site.Gallery: HTML.View {
        public var body: some HTML.View {
            HTML.ul { cards.map { card in HTML.li { card } } }.class(HTML.Site.Class.gallery)
        }
    }
#endif
