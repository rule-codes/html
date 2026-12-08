#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        /// What the list shows before anything is typed: headings, pills and whatever the site sets there.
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
            HTML.div { content }.class(HTML.Site.Class.fstart)
        }
    }
#endif
