#if Markdown
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout

    extension Markdown.HTML.Render.Rendering.Image {
        public struct Input: Sendable {
            public let source: String?
            public let alt: String?
            public let title: String?

            public init(source: String?, alt: String?, title: String?) {
                self.source = source
                self.alt = alt
                self.title = title
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Image.Input: Swift.Equatable {}
    extension Markdown.HTML.Render.Rendering.Image.Input: Swift.Hashable {}
#endif
