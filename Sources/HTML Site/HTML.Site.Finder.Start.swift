#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Start<Content: HTML.View> {
            public let content: Content

            public init(@HTML.Builder content: () -> Content) {
                self.content = content()
            }
        }
    }

    extension HTML.Site.Finder.Start: Sendable where Content: Sendable {}

    extension HTML.Site.Finder.Start: HTML.View {
        public var body: some HTML.View {
            HTML.div { content }
                .class(HTML.Site.Class.fstart)
                .attribute(HTML.Site.Finder.mark, "")
        }
    }
#endif
