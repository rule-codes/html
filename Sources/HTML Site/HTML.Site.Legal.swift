#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Legal: Sendable, Hashable {
            public var kicker: String?
            public var title: String
            public var note: String?
            // swift-linter:disable:next raw concept
            // REASON: the version line as the reader sees it, words and a date in the page's language; no version number is parsed or compared.
            public var version: String
            public var other: HTML.Site.Link?
            public var entries: [HTML.Site.Entry]

            public init(
                _ title: String,
                kicker: String? = nil,
                note: String? = nil,
                // swift-linter:disable:next raw concept
                // REASON: the version line as the reader sees it, words and a date in the page's language; no version number is parsed or compared.
                version: String,
                other: HTML.Site.Link? = nil,
                entries: [HTML.Site.Entry]
            ) {
                self.kicker = kicker
                self.title = title
                self.note = note
                self.version = version
                self.other = other
                self.entries = entries
            }
        }
    }

    extension HTML.Site.Legal: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                if let kicker {
                    HTML.p { kicker }.class(HTML.Site.Class.kicker)
                }
                HTML.h1 { title }
                if let note {
                    HTML.div { HTML.p { note } }.class(HTML.Site.Class.note)
                }
                HTML.p {
                    HTML.span { version }
                    if let other {
                        HTML.a(href: .init(value: other.address)) { other.label }
                    }
                }
                .class(HTML.Site.Class.soft, HTML.Site.Class.version)
                entries
            }
            .class(HTML.Site.Class.legal)
        }
    }
#endif
