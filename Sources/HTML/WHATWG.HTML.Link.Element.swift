import WHATWG_HTML

extension WHATWG.HTML.Link.Element {
    public static func canonical(_ href: WHATWG.HTML.Href.Attribute) -> Self {
        Self(href: href, rel: .canonical)
    }

    public static func alternate(
        hreflang: WHATWG.HTML.Hreflang.Attribute,
        href: WHATWG.HTML.Href.Attribute
    ) -> Self {
        Self(href: href, hreflang: hreflang, rel: .alternate)
    }
}
