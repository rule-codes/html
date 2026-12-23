#if Site
    import CSS
    public import HTML

    extension HTML.Site.Gallery {
        public struct Card: Sendable, Hashable {
            public let title: String
            public let address: String
            /// Short facts under the title, such as the owner and the number of users.
            public let facts: [String]
            public let text: String?
            /// What the card shows where a video site shows a still.
            public let code: HTML.Site.Code?

            public init(_ title: String, to address: String, facts: [String] = [], text: String? = nil, code: HTML.Site.Code? = nil) {
                self.title = title
                self.address = address
                self.facts = facts
                self.text = text
                self.code = code
            }
        }
    }

    extension HTML.Site.Gallery.Card: HTML.View {
        public var body: some HTML.View {
            HTML.a(href: .init(value: address)) {
                if let code {
                    HTML.pre {
                        HTML.code {
                            if let lines = code.lines {
                                HTML.Site.Code.runs(lines).map(HTML.Site.Code.Run.init)
                            } else {
                                code.text
                            }
                        }
                    }
                    .class(HTML.Site.Class.frame)
                    .attribute("aria-hidden", "true")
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
