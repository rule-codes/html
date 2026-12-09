#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        /// One option of a group: a link with its picture, its name and a line under it. It matches what is
        /// typed when its name or one of its `words` holds it.
        public struct Option<Art: HTML.View> {
            public let address: String
            public let name: String
            public let note: String?
            public let words: [String]
            public let art: Art

            public init(_ address: String, name: String, note: String? = nil, words: [String] = [], @HTML.Builder art: () -> Art) {
                self.address = address
                self.name = name
                self.note = note
                self.words = words
                self.art = art()
            }
        }
    }

    extension HTML.Site.Finder.Option: Sendable where Art: Sendable {}

    extension HTML.Site.Finder.Option: HTML.View {
        public var body: some HTML.View {
            HTML.a(href: .init(value: address)) {
                art
                HTML.span {
                    HTML.b { name }.attribute("data-name", name)
                    if let note {
                        HTML.small { note }
                    }
                }
            }
            .class(HTML.Site.Class.fopt)
            .attribute("role", "option")
            .attribute("hidden", "")
            .attribute("data-k", ([name] + (note.map { [$0] } ?? []) + words).joined(separator: " ").lowercased())
        }
    }

    extension HTML.Site.Finder.Option where Art == HTML.Site.Finder.Art {
        /// An option drawn with one of the frame's line drawings, or an empty tile stamped from its group's template.
        public init(_ address: String, name: String, note: String? = nil, words: [String] = [], glyph: HTML.Drawing? = nil) {
            self.init(address, name: name, note: note, words: words) { HTML.Site.Finder.Art(glyph) }
        }
    }
#endif
