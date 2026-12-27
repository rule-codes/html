#if Markdown
    import HTML
    import Renderer
    import Renderer_Document

    extension Markdown.HTML.Render.Rendering {

        struct Replay: HTML.View, Sendable {
            let actions: [Renderer::Renderer.Document.Action]
        }
    }

    extension Markdown.HTML.Render.Rendering.Replay {
        static func _render(
            _ view: borrowing Self,
            context: inout Renderer::Renderer.Document.Context
        ) {
            context.splice(view.actions)
        }
    }
#endif
