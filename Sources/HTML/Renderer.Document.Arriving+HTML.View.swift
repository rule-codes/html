#if !hasFeature(Embedded)
    import Renderer
    public import Renderer_Document
    import WHATWG_HTML

    extension Renderer.Document.Arriving: HTML.View where Content: HTML.View, Placeholder: HTML.View {}
#endif
