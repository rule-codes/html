#if Site
    public import Cardinal
    public import HTML

    extension HTML.Site.Gallery {
        public struct Shelf: Sendable, Hashable {
            public let title: String
            public let count: Cardinal
            public let text: String
            public let cards: [Card]
            public let all: HTML.Site.Link?

            public init(_ title: String, count: Cardinal, text: String, cards: [Card], all address: String? = nil, label: String = "See all {}") {
                self.title = title
                self.count = count
                self.text = text
                self.cards = Array(cards.prefix(HTML.Site.Gallery.size))
                self.all = address.map { .init(label.split(separator: Self.slot, omittingEmptySubsequences: false).joined(separator: "\(count)"), to: $0) }
            }
        }
    }

    extension HTML.Site.Gallery.Shelf {
        public static let slot = "{}"
    }

    extension HTML.Site.Gallery.Shelf: HTML.View {
        public var body: some HTML.View {
            HTML.section {
                HTML.h2 {
                    title
                    " "
                    HTML.span { "\(count)" }.class(HTML.Site.Class.tally)
                }
                HTML.p { text }.class(HTML.Site.Class.soft)
                HTML.Site.Gallery.Grid(cards: cards)
                if let all {
                    HTML.a(href: .init(value: all.address)) { all.label }.class(HTML.Site.Class.all)
                }
            }
            .class(HTML.Site.Class.shelf)
        }
    }
#endif
