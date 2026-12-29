#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Heading<Trailing: HTML.View> {
            public let title: String
            public let trailing: Trailing

            public init(_ title: String, @HTML.Builder trailing: () -> Trailing) {
                self.title = title
                self.trailing = trailing()
            }
        }
    }

    extension HTML.Site.Finder.Heading where Trailing == HTML.Empty {
        public init(_ title: String) {
            self.init(title) { HTML.Empty() }
        }
    }

    extension HTML.Site.Finder.Heading: Sendable where Trailing: Sendable {}

    extension HTML.Site.Finder.Heading: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.p { title }
                trailing
            }
            .class(HTML.Site.Class.fhd)
        }
    }

    extension HTML.Site.Finder.Heading: Swift.Equatable where Trailing: Swift.Equatable {}
    extension HTML.Site.Finder.Heading: Swift.Hashable where Trailing: Swift.Hashable {}
#endif
