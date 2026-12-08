#if Site
    public import HTML_CSS

    extension HTML.Site.Sidebar {
        /// The name of a control that shows a glyph alone, with the keys that do the same; it shows under the
        /// cursor or the keyboard's focus.
        public struct Tip: Sendable, Hashable {
            public var text: String
            public var keys: String?

            public init(_ text: String, keys: String? = nil) {
                self.text = text
                self.keys = keys
            }
        }
    }

    extension HTML.Site.Sidebar.Tip: HTML.View {
        public var body: some HTML.View {
            HTML.span {
                text
                if let keys {
                    HTML.kbd { keys }
                }
            }
            .class(HTML.Site.Class.tip)
            .attribute("aria-hidden", "true")
        }
    }
#endif
