#if !hasFeature(Embedded)
    import Renderer
    public import Renderer_Document
    import WHATWG_HTML

    extension Renderer.Document.Awaited: HTML.View where Content: HTML.View, Placeholder: HTML.View {}
#endif
