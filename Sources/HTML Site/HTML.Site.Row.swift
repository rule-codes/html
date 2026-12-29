#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Row<Content: HTML.View> {
            public let title: String
            public let facts: [String]
            public let id: String?
            public let opening: Opening
            public let content: Content

            public init(
                _ title: String,
                facts: [String] = [],
                id: String? = nil,
                opening: Opening = .shown,
                @HTML.Builder content: () -> Content
            ) {
                self.title = title
                self.facts = facts
                self.id = id
                self.opening = opening
                self.content = content()
            }
        }
    }

    extension HTML.Site.Row: Sendable where Content: Sendable {}

    extension HTML.Site.Row: HTML.View {
        public var body: some HTML.View {
            switch opening {
            case .shown:
                HTML.li {
                    head
                    content
                }
                .class(HTML.Site.Class.item)
                .attribute("id", id)

            case .folded(let group):
                HTML.li {
                    HTML.details {
                        HTML.summary {
                            head
                            HTML.span { "⌄" }.class(HTML.Site.Class.more).attribute("aria-hidden", "true")
                        }
                        HTML.div { content }.class(HTML.Site.Class.opened)
                    }
                    .attribute("name", group)
                }
                .class(HTML.Site.Class.item)
                .attribute("id", id)
            }
        }

        var head: some HTML.View {
            HTML.span {
                HTML.span { title }.class(HTML.Site.Class.heading)
                if !facts.isEmpty {
                    HTML.span {
                        facts.map { fact in HTML.span { fact } }
                    }
                    .class(HTML.Site.Class.facts)
                }
            }
            .class(HTML.Site.Class.headline)
        }
    }

    extension HTML.Site.Row: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Row: Swift.Hashable where Content: Swift.Hashable {}
#endif
