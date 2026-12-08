#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// What can be done with a row of a listing, as a row of buttons.
        public struct Actions<Content: HTML.View> {
            public let content: Content

            public init(@HTML.Builder content: () -> Content) {
                self.content = content()
            }
        }
    }

    extension HTML.Site.Actions: Sendable where Content: Sendable {}

    extension HTML.Site.Actions: HTML.View {
        public var body: some HTML.View {
            HTML.div { content }.class(HTML.Site.Class.actions)
        }
    }
#endif
