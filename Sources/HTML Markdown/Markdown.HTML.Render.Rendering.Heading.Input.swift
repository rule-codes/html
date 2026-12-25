#if Markdown
    import CSS_Theming
    import HTML
    import HTML_CSS

    extension Markdown.HTML.Render.Rendering.Heading {
        public struct Input: Sendable {
            public let level: Int
            public let slug: String
            public let plainText: String
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(
                level: some BinaryInteger,
                slug: String,
                plainText: String,
                children: [Markdown.HTML.Render.Rendering.Action]
            ) {
                self.level = Int(level)
                self.slug = slug
                self.plainText = plainText
                self.children = children
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Heading.Input: Hashable {}
#endif
