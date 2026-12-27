#if Site
    public import Cardinal
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Gallery: Sendable, Hashable {
            public let name: String
            public let cards: [Card]
            public let next: HTML.Site.Link?

            public init(_ cards: [Card], from offset: Cardinal = .zero, name: String = "cards", more: String = "More", address: (Cardinal) -> String) {
                let shown = cards.dropFirst(Int(clamping: UInt(offset))).prefix(Self.size)
                self.name = name
                self.cards = Array(shown)
                self.next =
                    shown.endIndex < cards.endIndex
                    ? .init(more, to: address(Cardinal(UInt(bitPattern: shown.endIndex)))) : nil
            }
        }
    }

    extension HTML.Site.Gallery {
        public static let size = 30

        public static let hook = "data-site-gallery"

        public static let following = "data-site-more"
    }

    extension HTML.Site.Gallery: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.Site.Gallery.Grid(cards: cards)
                if let next {
                    HTML.a(href: .init(value: next.address)) { next.label }
                        .class(HTML.Site.Class.next)
                        .attribute(Self.following, "")
                }
            }
            .class(HTML.Site.Class.paged)
            .attribute(Self.hook, name)
            HTML.script { HTML.Site.Gallery.Script.source }
        }
    }
#endif
