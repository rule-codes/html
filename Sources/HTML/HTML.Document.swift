public import Renderer
public import Renderer_Document
import WHATWG_HTML

extension HTML {

    public struct Document<Body: HTML.View, Head: HTML.View> {
        public let head: Head
        public let body: Body

        public init(
            @HTML.Builder body: () -> Body,
            @HTML.Builder head: () -> Head = { HTML.Empty() }
        ) {
            self.body = body()
            self.head = head()
        }
    }
}

extension HTML.Document: HTML.__DocumentProtocol {
    @_implements(Renderer.Document.View,Body)
    public typealias _RenderingBody = Body
}

extension HTML.Document {

    public init(
        @HTML.Builder head: () -> Head,
        @HTML.Builder body: () -> Body
    ) {
        self.body = body()
        self.head = head()
    }
}

extension HTML.Document: Sendable where Body: Sendable, Head: Sendable {}

extension HTML.Document {
    public typealias `Protocol` = HTML.__DocumentProtocol
}

extension HTML.Document: Swift.Equatable where Body: Swift.Equatable, Head: Swift.Equatable {}
extension HTML.Document: Swift.Hashable where Body: Swift.Hashable, Head: Swift.Hashable {}
