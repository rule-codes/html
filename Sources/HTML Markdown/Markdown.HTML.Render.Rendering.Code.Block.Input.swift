#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Code.Block {
        public struct Input: Sendable {
            public let language: String?
            public let code: String
            public let highlightLines: String?

            public init(language: String?, code: String, highlightLines: String?) {
                self.language = language
                self.code = code
                self.highlightLines = highlightLines
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Code.Block.Input: Swift.Equatable {}
    extension Markdown.HTML.Render.Rendering.Code.Block.Input: Swift.Hashable {}
#endif
