#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A block of code, shown as written: its lines keep their breaks and their spaces, and a
        /// line that is too wide scrolls inside the block.
        public struct Code: Sendable, Hashable {
            public let text: String
            public let copy: String?
            public let copied: String

            public init(_ text: String, copy: String? = nil, copied: String = "Copied") {
                self.text = text
                self.copy = copy
                self.copied = copied
            }
        }
    }

    extension HTML.Site.Code: HTML.View {
        public var body: some HTML.View {
            HTML.pre {
                if let copy {
                    HTML.button { copy }
                        .attribute("type", "button")
                        .attribute("data-copy", text)
                        .attribute("data-copied", copied)
                        .class(HTML.Site.Class.copy)
                }
                HTML.code { text }
            }
            .class(HTML.Site.Class.code)
        }
    }
#endif
