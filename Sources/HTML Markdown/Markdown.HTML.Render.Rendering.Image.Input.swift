#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    import WHATWG_HTML_Render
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
