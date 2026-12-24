import Byte
import Renderer
import WHATWG_HTML

extension HTML {

    public struct Doctype: HTML.View {

        public init() {}
    }
}

extension HTML.Doctype {

    public var body: some HTML.View {
        HTML.Raw([Byte].html.tag.doctype)
    }
}

extension HTML.Doctype: Swift.Sendable {}
extension HTML.Doctype: Swift.Equatable {}
extension HTML.Doctype: Swift.Hashable {}
