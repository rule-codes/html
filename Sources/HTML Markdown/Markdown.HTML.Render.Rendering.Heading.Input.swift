#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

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
#endif
