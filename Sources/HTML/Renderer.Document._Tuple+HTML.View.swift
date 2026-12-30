#if !hasFeature(Embedded)
    import Renderer
    public import Renderer_Document
    import WHATWG_HTML

    extension Renderer.Document._Tuple: HTML.View where repeat each Content: HTML.View {}
#endif
