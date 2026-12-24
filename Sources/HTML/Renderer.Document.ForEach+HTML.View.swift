import Renderer
public import Renderer_Document
import WHATWG_HTML

extension Renderer.Document.ForEach: HTML.View where Content: HTML.View {}
