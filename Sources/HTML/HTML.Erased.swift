public import Renderer
public import Renderer_Document
import WHATWG_HTML

extension HTML {

    // SAFETY: renderInto is a non-Sendable closure that captures only a HTML.View value and is called only by the render that owns this view
    public struct Erased: HTML.View, @unchecked Sendable {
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
    public var body: Never { Self.unrendered }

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
