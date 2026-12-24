public import Renderer
public import Renderer_Document
import WHATWG_HTML

extension HTML {
    public struct _Attributes<Content: HTML.View>: HTML.View {
        public let content: Content

        public var attributes: HTML.Context.Attributes

        public init(content: Content, attributes: HTML.Context.Attributes) {
            self.content = content
            self.attributes = attributes
        }
    }
}

extension HTML._Attributes {
    public func attribute(_ name: String, _ value: String? = "") -> HTML._Attributes<Content> {
        var copy = self
        copy.attributes[name] = value
        return copy
    }

    public typealias Body = Never
    public var body: Never { Self.unrendered }

    public static func _render(
        _ view: borrowing Self,
        context: inout Renderer.Document.Context
    ) {
        context.open(push: .attributes, pop: .attributes)
        view.attributes.forEach { key, value in
            context.set(attribute: key, value)
        }
        Content._render(view.content, context: &context)
    }
}

extension HTML._Attributes: Sendable where Content: Sendable {}
