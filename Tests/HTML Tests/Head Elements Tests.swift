import HTML
import Testing

#if Site
    import HTML_Site
    import IETF_BCP_47
#endif

enum `Head Elements Tests` {}

extension `Head Elements Tests` {
    @Suite enum Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Head Elements Tests`.Test.Unit {
    @Test
    func `Canonical link`() throws {
        let rendered = try String(WHATWG.HTML.Link.Element.canonical("https://example.com/en/page"))
        #expect(rendered == #"<link rel="canonical" href="https://example.com/en/page">"#)
    }

    @Test
    func `Alternate language link`() throws {
        let rendered = try String(
            WHATWG.HTML.Link.Element.alternate(hreflang: "nl", href: "https://example.com/nl/page")
        )
        #expect(
            rendered == #"<link rel="alternate" hreflang="nl" href="https://example.com/nl/page">"#
        )
    }

    @Test
    func `Alternate link for x-default`() throws {
        let rendered = try String(
            WHATWG.HTML.Link.Element.alternate(hreflang: .default, href: "https://example.com/page")
        )
        #expect(
            rendered
                == #"<link rel="alternate" hreflang="x-default" href="https://example.com/page">"#
        )
    }

    #if Site
        @Test
        func `Alternate link for an BCP 47 language tag`() throws {
            let tag = try IETF.BCP.`47`.Tag("nl-NL")
            let rendered = try String(
                WHATWG.HTML.Link.Element.alternate(
                    hreflang: .init(language: tag),
                    href: "https://example.com/nl/page"
                )
            )
            #expect(
                rendered
                    == #"<link rel="alternate" hreflang="nl-NL" href="https://example.com/nl/page">"#
            )
        }
    #endif

    @Test
    func `Theme color without media`() throws {
        let rendered = try String(WHATWG.HTML.Meta.Element.theme("#ffffff"))
        #expect(rendered == ##"<meta name="theme-color" content="#ffffff">"##)
    }

    @Test
    func `Theme color with media`() throws {
        let rendered = try String(
            WHATWG.HTML.Meta.Element.theme("#000000", media: "(prefers-color-scheme: dark)")
        )
        #expect(rendered.contains(#"name="theme-color""#))
        #expect(rendered.contains(##"content="#000000""##))
        #expect(rendered.contains(#"media="(prefers-color-scheme: dark)""#))
    }

    @Test
    func `Theme color for light and dark`() throws {
        let rendered = try String(
            WHATWG.HTML.Head.Element {
                WHATWG.HTML.Meta.Element.theme(light: "#ffffff", dark: "#000000")
            }
        )
        #expect(
            rendered
                == ##"<head><meta name="theme-color" media="(prefers-color-scheme: light)" content="#ffffff"><meta name="theme-color" media="(prefers-color-scheme: dark)" content="#000000"></head>"##
        )
    }

    @Test
    func `js class script`() throws {
        let rendered = try String(WHATWG.HTML.Script.Element.js())
        #expect(rendered == #"<script>document.documentElement.classList.add("js")</script>"#)
    }

    @Test
    func `js class script with a nonce`() throws {
        let rendered = try String(WHATWG.HTML.Script.Element.js(nonce: "abc123"))
        #expect(rendered.contains(#"nonce="abc123""#))
        #expect(rendered.contains(#">document.documentElement.classList.add("js")</script>"#))
    }
}

extension `Head Elements Tests`.Test.`Edge Case` {
    @Test
    func `Canonical URL is escaped in the attribute`() throws {
        let rendered = try String(
            WHATWG.HTML.Link.Element.canonical(#"https://example.com/?a=1&b="2"<x>"#)
        )
        #expect(!rendered.contains(#"b="2""#))
        #expect(rendered.contains("&amp;"))
        #expect(rendered.contains("&quot;"))
    }

    @Test
    func `Alternate URL is escaped in the attribute`() throws {
        let rendered = try String(
            WHATWG.HTML.Link.Element.alternate(hreflang: "de", href: #"https://example.com/?q="x"&r"#)
        )
        #expect(rendered.contains(#"href="https://example.com/?q=&quot;x&quot;&amp;r""#))
    }

    @Test
    func `Theme color and media are escaped in the attributes`() throws {
        let rendered = try String(WHATWG.HTML.Meta.Element.theme(#"a&"b"#, media: #"c&"d"#))
        #expect(
            rendered == #"<meta name="theme-color" media="c&amp;&quot;d" content="a&amp;&quot;b">"#
        )
    }
}
