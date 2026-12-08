#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A page that says one thing and offers one way on: a thanks, a refusal, a page not found.
        public struct Message: Sendable, Hashable {
            public var title: String
            public var text: String
            public var link: HTML.Site.Link

            public init(_ title: String, text: String, link: HTML.Site.Link) {
                self.title = title
                self.text = text
                self.link = link
            }
        }
    }

    extension HTML.Site.Message: HTML.View {
        public var body: some HTML.View {
            HTML.h1 { title }
            HTML.p { text }.class(HTML.Site.Class.lead)
            HTML.p { HTML.a(href: .init(value: link.address)) { link.label } }
        }
    }
#endif
