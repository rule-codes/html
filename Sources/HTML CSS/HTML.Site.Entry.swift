#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Entry: Sendable, Hashable {
            public var title: String
            public var text: String
            public var level: Level

            public init(_ title: String, text: String, level: Level = .second) {
                self.title = title
                self.text = text
                self.level = level
            }
        }
    }

    extension HTML.Site.Entry {
        public enum Level: Sendable, Hashable {
            case second
            case third
        }
    }

    extension HTML.Site.Entry: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element(tag: "section") {
                switch level {
                case .second: HTML.h2 { title }
                case .third: HTML.h3 { title }
                }
                HTML.p { text }
            }
        }
    }
#endif
