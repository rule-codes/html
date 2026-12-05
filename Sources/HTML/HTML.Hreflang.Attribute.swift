public import IETF_RFC_5646
import WHATWG_HTML

extension HTML.Hreflang.Attribute {
    /// `x-default`: the alternate page for a reader whose language no other alternate matches.
    ///
    /// Search engines read this value; the HTML standard does not define it.
    @inlinable public static var `default`: Self { "x-default" }
}

extension HTML.Hreflang.Attribute {
    /// The language of the linked page, as an RFC 5646 language tag: `hreflang="nl-NL"`.
    ///
    /// The value is the tag's text, `IETF.RFC.5646.Tag.value`.
    public init(language: IETF.RFC.`5646`.Tag) {
        self = .init(value: language.value)
    }
}
