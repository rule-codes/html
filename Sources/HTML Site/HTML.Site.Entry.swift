#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Entry: Sendable, Hashable {
            public var title: String
            public var text: String
            public var level: Level
            public var link: HTML.Site.Link?

            public init(_ title: String, text: String, level: Level = .second, link: HTML.Site.Link? = nil) {
                self.title = title
                self.text = text
                self.level = level
                self.link = link
            }
        }
    }

    extension HTML.Site.Entry: HTML.View {
        public var body: some HTML.View {
            HTML.section {
                switch level {
                case .second: HTML.h2 { title }
                case .third: HTML.h3 { title }
                }
                HTML.p { text }
                if let link {
                    HTML.p { HTML.a(href: .init(value: link.address)) { link.label } }
                }
            }
        }
    }
#endif
