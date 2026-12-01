import HTML_Standard

extension HTML.Link.Element {
    /// The page's canonical URL: `<link rel="canonical" href="…">`.
    ///
    /// The URL is written as the `href` attribute, escaped like any attribute value.
    public static func canonical(_ href: HTML.Href.Attribute) -> Self {
        Self(href: href, rel: .canonical)
    }

    /// The same page in another language: `<link rel="alternate" hreflang="…" href="…">`.
    ///
    /// Pass `.default` as the language for the page shown when no other language matches.
    public static func alternate(
        hreflang: HTML.Hreflang.Attribute,
        href: HTML.Href.Attribute
    ) -> Self {
        Self(href: href, hreflang: hreflang, rel: .alternate)
    }
}
