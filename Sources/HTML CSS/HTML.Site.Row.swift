#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// One row of a listing: its title with what is known about it on a line beside it, then whatever the row holds.
        /// `opening` says whether the rest shows at once, or opens from the title; rows of one `group` open one
        /// at a time.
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

    extension HTML.Site.Row {
        /// Whether a row's content shows at once, or opens from its title, one row of the group at a time.
        public enum Opening: Sendable, Hashable {
            case shown
            case folded(group: String)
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
#endif
