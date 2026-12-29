#if Site
    import CSS
    public import HTML

    extension HTML.Site {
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

    extension HTML.Site.Actions: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Actions: Swift.Hashable where Content: Swift.Hashable {}
#endif
