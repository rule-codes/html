#if Markdown
    public import Cardinal

    extension Markdown.HTML.Render {
        public struct Section {
            public let title: String
            public let id: String
            public let level: Cardinal
            public let timestamp: Markdown.HTML.Render.Timestamp?

            public init(
                title: String,
                id: String,
                level: Cardinal,
                timestamp: Markdown.HTML.Render.Timestamp?
            ) {
                self.title = title
                self.id = id
                self.level = level
                self.timestamp = timestamp
            }
        }
    }

    extension Markdown.HTML.Render.Section {
        public var anchor: String {
            "#\(id)"
        }
    }

    extension Markdown.HTML.Render.Section: Swift.Sendable {}
    extension Markdown.HTML.Render.Section: Swift.Equatable {}
    extension Markdown.HTML.Render.Section: Swift.Hashable {}
#endif
