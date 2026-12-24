import Byte
import WHATWG_HTML

extension HTML.Context {

    struct State {
        let tag: String
        let isVoid: Bool
        let isBlock: Bool
        let savedAttributes: HTML.Context.Attributes
        let savedIndentation: [Byte]
        let savedLayout: Layout
    }
}
