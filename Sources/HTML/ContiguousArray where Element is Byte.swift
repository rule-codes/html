public import Byte
import WHATWG_HTML

extension ContiguousArray where Element == Byte {
    public static var html: HTML.Type {
        HTML.self
    }
}
