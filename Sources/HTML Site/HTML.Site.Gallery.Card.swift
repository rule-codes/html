#if Site
    import CSS
    public import HTML

    extension HTML.Site.Gallery {
        public struct Card: Sendable, Hashable {
            public let title: String
            public let address: String
            public let facts: [String]
            public let text: String?
            public let picture: Picture?

            public init(_ title: String, to address: String, facts: [String] = [], text: String? = nil, picture: Picture? = nil) {
                self.title = title
                self.address = address
                self.facts = facts
                self.text = text
                self.picture = picture
            }
        }
    }

    extension HTML.Site.Gallery.Card: HTML.View {
        public var body: some HTML.View {
            HTML.a(href: .init(value: address)) {
                if let picture {
                    picture
                }
                HTML.strong { title }
                if !facts.isEmpty {
                    HTML.span { facts.joined(separator: " · ") }.class(HTML.Site.Class.facts)
                }
                if let text {
                    HTML.span { text }.class(HTML.Site.Class.about)
                }
            }
            .class(HTML.Site.Class.tile)
        }
    }
#endif
