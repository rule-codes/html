import WHATWG_HTML

extension HTML.Link.Element {
    public static func canonical(_ href: HTML.Href.Attribute) -> Self {
        Self(href: href, rel: .canonical)
    }

    public static func alternate(
        hreflang: HTML.Hreflang.Attribute,
        href: HTML.Href.Attribute
    ) -> Self {
        Self(href: href, hreflang: hreflang, rel: .alternate)
    }
}
