public import IETF_RFC_5646
import WHATWG_HTML

extension HTML.Hreflang.Attribute {
    @inlinable public static var `default`: Self { "x-default" }
}

extension HTML.Hreflang.Attribute {
    public init(language: IETF.RFC.`5646`.Tag) {
        self = .init(value: language.value)
    }
}
