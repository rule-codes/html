import Byte
import Renderer
import WHATWG_HTML

extension StringProtocol {

    public init(
        _ html: some HTML.View,
        configuration: HTML.Render.Configuration? = nil
    ) throws(HTML.Render.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(html, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    @inlinable
    public init<T: HTML.View>(
        _ view: T,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let bytes = await ContiguousArray<Byte>(view, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    public init(
        _ document: some HTML.Document.`Protocol`,
        configuration: HTML.Render.Configuration? = nil
    ) throws(HTML.Render.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(document, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    @inlinable
    public init<T: HTML.Document.`Protocol`>(
        _ document: T,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let bytes = await ContiguousArray<Byte>(document, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}
