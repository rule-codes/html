#if Markdown
    extension Markdown.HTML.Render.Configuration.Slug {
        public struct Input: Sendable {
            public let text: String
            public let existingSlugs: Swift.Set<String>

            public init(text: String, existingSlugs: Swift.Set<String>) {
                self.text = text
                self.existingSlugs = existingSlugs
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Slug.Input: Swift.Equatable {}
    extension Markdown.HTML.Render.Configuration.Slug.Input: Swift.Hashable {}
#endif
