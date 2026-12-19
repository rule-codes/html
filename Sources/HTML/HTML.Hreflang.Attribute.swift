public import IETF_BCP_47
import WHATWG_HTML

extension HTML.Hreflang.Attribute {
    @inlinable public static var `default`: Self { "x-default" }
}

extension HTML.Hreflang.Attribute {
    public init(language: IETF.BCP.`47`.Tag) {
        self = .init(value: language.value)
    }
}
