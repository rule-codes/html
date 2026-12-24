import Renderer
public import Renderer_Document
import WHATWG_HTML

#if !hasFeature(Embedded)
    extension Renderer.Document._Tuple: HTML.View where repeat each Content: HTML.View {}
#endif
