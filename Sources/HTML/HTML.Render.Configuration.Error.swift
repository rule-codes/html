import ASCII
import Byte
import Renderer
import WHATWG_HTML

extension HTML.Render.Configuration {
    public struct Error: Swift.Error {

        public let message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension HTML.Render.Configuration.Error: Swift.Equatable {}
extension HTML.Render.Configuration.Error: Swift.Hashable {}
