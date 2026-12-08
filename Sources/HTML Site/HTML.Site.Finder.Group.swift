#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        /// One group of the results: its heading, and its options, of which it shows at most `most` at once.
        public struct Group<Options: HTML.View> {
            public let title: String
            public let most: Int
            public let options: Options

            public init(_ title: String, most: Int = 4, @HTML.Builder options: () -> Options) {
                self.title = title
                self.most = most
                self.options = options()
            }
        }
    }

    extension HTML.Site.Finder.Group: Sendable where Options: Sendable {}

    extension HTML.Site.Finder.Group: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.p { title }.class(HTML.Site.Class.fhd)
                options
            }
            .class(HTML.Site.Class.fgroup)
            .attribute("role", "group")
            .attribute("aria-label", title)
            .attribute("data-most", "\(most)")
        }
    }
#endif
