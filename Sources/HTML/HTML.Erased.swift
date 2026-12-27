public import Renderer
public import Renderer_Document
import WHATWG_HTML

extension HTML {

    public struct Erased: HTML.View {
        let renderInto: (inout Renderer.Document.Context) -> Void

        public init<T: HTML.View>(_ base: T) {
            if let erased = base as? HTML.Erased {
                self = erased
            } else {
                self.renderInto = { context in T._render(base, context: &context) }
            }
        }
    }
}

extension HTML.Erased {
    public typealias Body = Never

    public static func _render(
        _ view: borrowing HTML.Erased,
        context: inout Renderer.Document.Context
    ) {
        view.renderInto(&context)
    }
}

extension HTML.Erased {

    public init<Content: HTML.View>(@HTML.Builder _ closure: () -> Content) {
        self.init(closure())
    }
}
