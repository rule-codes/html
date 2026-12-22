#if Markdown
    import CSS_HTML_Render
    import HTML_Render
    import Ownership
    import Renderer
    import Renderer_Document

    extension Markdown.HTML.Render.Rendering.Frame {
        struct Capture {
            var actions: [Renderer::Renderer.Document.Action] = []
            var childrenIndex: Int? = nil
        }
    }
#endif
