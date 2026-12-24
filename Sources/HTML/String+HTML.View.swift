import Renderer
import Renderer_Document
import WHATWG_HTML

extension String: HTML.View, @retroactive Renderer.Document.View {
    public var body: HTML.Text {
        HTML.Text(self)
    }
}
