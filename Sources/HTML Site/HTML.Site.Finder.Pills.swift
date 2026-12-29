#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Pills<Content: HTML.View> {
            public let content: Content

            public init(@HTML.Builder content: () -> Content) {
                self.content = content()
            }
        }
    }

    extension HTML.Site.Finder.Pills: Sendable where Content: Sendable {}

    extension HTML.Site.Finder.Pills: HTML.View {
        public var body: some HTML.View {
            HTML.ul { content }.class(HTML.Site.Class.fpills)
        }
    }

    extension HTML.Site.Finder.Pills: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Finder.Pills: Swift.Hashable where Content: Swift.Hashable {}
#endif
