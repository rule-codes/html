#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A block of code, shown as written: its lines keep their breaks and their spaces, and a
        /// line that is too wide scrolls inside the block.
        public struct Code: Sendable, Hashable {
            public let text: String

            public init(_ text: String) {
                self.text = text
            }
        }
    }

    extension HTML.Site.Code: HTML.View {
        public var body: some HTML.View {
            HTML.pre { HTML.code { text } }
                .class(HTML.Site.Class.code)
        }
    }
#endif
