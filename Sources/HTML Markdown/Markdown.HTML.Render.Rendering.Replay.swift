#if Markdown
    import WHATWG_HTML_Render
    import Renderer
    import Renderer_Document

    extension Markdown.HTML.Render.Rendering {

        struct Replay: WHATWG.HTML.View, Sendable {
            let actions: [Renderer::Renderer.Document.Action]
        }
    }

    extension Markdown.HTML.Render.Rendering.Replay {
        var body: Never { fatalError("rendering is performed by _render") }

        static func _render(
            _ view: borrowing Self,
            context: inout Renderer::Renderer.Document.Context
        ) {
            context.splice(view.actions)
        }
    }
#endif
