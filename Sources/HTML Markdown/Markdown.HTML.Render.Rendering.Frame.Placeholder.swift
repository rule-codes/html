#if Markdown
    import CSS_HTML_Render
    import WHATWG_HTML_Render
    import Ownership
    import Renderer
    import Renderer_Document

    extension Markdown.HTML.Render.Rendering.Frame {

        public struct Placeholder: WHATWG.HTML.View, Sendable {
            public init() {}
        }
    }

    extension Markdown.HTML.Render.Rendering.Frame.Placeholder {
        public var body: Never { fatalError("rendering is performed by _render") }

        public static func _render(
            _ view: borrowing Self,
            context: inout Renderer::Renderer.Document.Context
        ) {

            context.splice([])
        }
    }

    extension Markdown.HTML.Render.Rendering.Frame.Placeholder: Swift.Equatable {}
    extension Markdown.HTML.Render.Rendering.Frame.Placeholder: Swift.Hashable {}
#endif
