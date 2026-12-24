import Renderer
public import Renderer_Document
import WHATWG_HTML

extension Renderer.Document.Conditional: HTML.View where First: HTML.View, Second: HTML.View {}
