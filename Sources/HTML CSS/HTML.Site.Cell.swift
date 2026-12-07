#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// One cell of a row of an `HTML.Site.Table`, with the head of its column, which a narrow screen shows before it.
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
#endif
