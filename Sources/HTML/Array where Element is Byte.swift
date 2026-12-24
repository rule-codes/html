public import Byte
import WHATWG_HTML

extension Array where Element == Byte {
    public static var html: HTML.Type {
        HTML.self
    }
}
