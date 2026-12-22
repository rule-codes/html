#if Markdown
    extension Markdown.HTML.Render.Timestamp {
        public struct Hook: Sendable, Hashable {
            public var name: String

            public init(_ name: String) {
                self.name = name
            }
        }
    }

    extension Markdown.HTML.Render.Timestamp.Hook {
        public static let `default` = Self("data-timestamp")
    }
#endif
