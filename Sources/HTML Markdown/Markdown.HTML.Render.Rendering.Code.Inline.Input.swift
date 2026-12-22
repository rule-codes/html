#if Markdown
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Rendering.Code.Inline {
        public struct Input: Sendable {
            public let code: String

            public init(code: String) {
                self.code = code
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Code.Inline.Input: Swift.Equatable {}
    extension Markdown.HTML.Render.Rendering.Code.Inline.Input: Swift.Hashable {}
#endif
