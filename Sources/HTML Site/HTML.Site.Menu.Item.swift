#if Site
    public import HTML_CSS

    extension HTML.Site.Menu {
        public struct Item: Sendable, Hashable {
            public var link: HTML.Site.Link
            public var glyph: HTML.Drawing?
            public var hook: String?

            public init(_ link: HTML.Site.Link, glyph: HTML.Drawing? = nil, hook: String? = nil) {
                self.link = link
                self.glyph = glyph
                self.hook = hook
            }
        }
    }

    extension HTML.Site.Menu.Item: HTML.View {
        public var body: some HTML.View {
            HTML.a(href: .init(value: link.address)) {
                if let glyph {
                    glyph
                }
                link.label
            }
            .attribute(hook ?? "", hook == nil ? nil : "")
        }
    }
#endif
