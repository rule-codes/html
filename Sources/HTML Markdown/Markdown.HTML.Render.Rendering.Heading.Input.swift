#if Markdown
    public import Cardinal
    import CSS_Theming
    import HTML
    import HTML_CSS

    extension Markdown.HTML.Render.Rendering.Heading {
        public struct Input: Sendable {
            public let level: Cardinal
            public let slug: String
            public let plainText: String
            public let children: [Markdown.HTML.Render.Rendering.Action]

            public init(
                level: Cardinal,
                slug: String,
                plainText: String,
                children: [Markdown.HTML.Render.Rendering.Action]
            ) {
                self.level = level
                self.slug = slug
                self.plainText = plainText
                self.children = children
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Heading.Input: Hashable {}
#endif
