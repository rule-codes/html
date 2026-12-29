#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Cell<Content: HTML.View> {
            public let head: String
            public let content: Content

            public init(_ head: String, @HTML.Builder content: () -> Content) {
                self.head = head
                self.content = content()
            }
        }
    }

    extension HTML.Site.Cell: Sendable where Content: Sendable {}

    extension HTML.Site.Cell: HTML.View {
        public var body: some HTML.View {
            HTML.td { content }.attribute("data-head", head)
        }
    }

    extension HTML.Site.Cell: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Cell: Swift.Hashable where Content: Swift.Hashable {}
#endif
