import ASCII
public import Renderer
public import Renderer_Document
import WHATWG_HTML

extension HTML {

    public struct Text: HTML.View, Sendable {

        public let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension HTML.Text {
    public typealias Body = Never
    public var body: Never { Self.unrendered }

    public static func _render(
        _ view: borrowing Self,
        context: inout Renderer.Document.Context
    ) {
        context.text(view.text)
    }

    public static func + (lhs: Self, rhs: Self) -> Self {
        HTML.Text(lhs.text + rhs.text)
    }
}

extension HTML.Text: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

extension HTML.Text: ExpressibleByStringInterpolation {}

extension HTML.Text: Swift.Equatable {}
extension HTML.Text: Swift.Hashable {}
