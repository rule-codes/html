#if WhatwgUrl
    import HTML_Page
    import Ordinal
    import Testing
    import WHATWG_HTML
    import WHATWG_URL

    extension WHATWG.HTML.Page {
        @Suite
        struct Reading {
            static let base = WHATWG.URL(parsing: "https://example.com/app")!

            static let full = """
                <!doctype html><html><head>
                <title>Calculator | Example Ltd</title>
                <meta name="description" content="Works out the statutory interest &amp; shows how.">
                <meta property="og:site_name" content="Example">
                <META NAME=Description CONTENT="ignored, the first one wins">
                <link rel="icon" href="/favicon-32.png" sizes="32x32">
                <link rel="apple-touch-icon" href="/touch.png" sizes="180x180">
                <!-- <meta name="keywords" content="hidden"> <a href="/terms">no</a> -->
                <script type="application/ld+json">{"@type":"SoftwareApplication","name":"Calculator"}</script>
                <script>var x = "<a href='/privacy-fake'>privacy</a>";</script>
                </head><body>
                <a href="/terms-of-service">Terms of service</a>
                <a href='https://example.com/privacy'>Privacy notice</a>
                <p>Example Ltd &middot; Company number 1234 5678</p>
                </body></html>
                """

            @Test
            func `a page gives its title, meta values, links, anchors, JSON-LD and text`() {
                let page = WHATWG.HTML.Page(Self.full)
                #expect(page.title == "Calculator | Example Ltd")
                #expect(page.meta["description"] == "Works out the statutory interest & shows how.")
                #expect(page.meta["og:site_name"] == "Example")
                #expect(page.meta["keywords"] == nil)
                #expect(page.links == [Link(rel: "icon", href: .init("/favicon-32.png"), size: 32), Link(rel: "apple-touch-icon", href: .init("/touch.png"), size: 180)])
                #expect(page.anchors.map(\.text) == ["Terms of service", "Privacy notice"])
                #expect(page.data == [#"{"@type":"SoftwareApplication","name":"Calculator"}"#])
                #expect(page.text.contains("Company number 1234 5678") && !page.text.contains("privacy-fake"))
            }

            @Test
            func `inline scripts are kept with their types, and a script with a source is not`() {
                let page = WHATWG.HTML.Page(
                    """
                    <script type="application/ld+json">{"a":1}</script>
                    <script>var x = {"b":2};</script>
                    <script type="text/javascript" src="/app.js"></script>
                    """
                )
                #expect(page.data == [#"{"a":1}"#])
                #expect(page.scripts == [Script(type: "application/ld+json", body: #"{"a":1}"#), Script(type: "", body: #"var x = {"b":2};"#)])
            }

            @Test
            func `the icon is the largest touch icon, else the largest icon, resolved against the page`() {
                #expect(WHATWG.HTML.Page(Self.full).icon(at: Self.base)?.description == "https://example.com/touch.png")
                let plain = WHATWG.HTML.Page(#"<link rel="shortcut icon" href="icon.png"><link rel="icon" href="big.png" sizes="64x64 any">"#)
                #expect(plain.icon(at: WHATWG.URL(parsing: "https://example.com/en/")!)?.description == "https://example.com/en/big.png")
                #expect(WHATWG.HTML.Page("<p>none</p>").icon(at: Self.base) == nil)
            }

            @Test
            func `a link is found by a word in its address or its text`() {
                let page = WHATWG.HTML.Page(Self.full)
                #expect(page.link(saying: ["Terms"], at: Self.base)?.description == "https://example.com/terms-of-service")
                #expect(page.link(saying: ["privacy"], at: Self.base)?.description == "https://example.com/privacy")
                #expect(page.link(saying: ["cookies"], at: Self.base) == nil)
            }

            @Test
            func `a fragment, an empty address or another scheme is no link`() {
                #expect(WHATWG.HTML.Page.resolved(.init("#top"), at: Self.base) == nil)
                #expect(WHATWG.HTML.Page.resolved(.init(""), at: Self.base) == nil)
                #expect(WHATWG.HTML.Page.resolved(.init("mailto:hello@example.com"), at: Self.base) == nil)
                #expect(WHATWG.HTML.Page.resolved(.init("javascript:void(0)"), at: Self.base) == nil)
            }

            @Test
            func `a character reference is decoded once, and what noscript and template hold is left out`() {
                let page = WHATWG.HTML.Page(
                    """
                    <title>Fees &amp;amp; terms</title>
                    <noscript><a href="/terms-noscript">Terms</a></noscript>
                    <template><a href="/privacy-template">Privacy</a></template>
                    <a href="/legal?page=terms&amp;lang=en">Terms &amp;amp; conditions</a>
                    """
                )
                #expect(page.title == "Fees &amp; terms")
                #expect(page.anchors == [Anchor(href: .init("/legal?page=terms&lang=en"), text: "Terms &amp; conditions")])
                #expect(page.link(saying: ["terms"], at: Self.base)?.description == "https://example.com/legal?page=terms&lang=en")
            }

            @Test
            func `the text separates words at blocks and line breaks, never at inline elements or images`() {
                let page = WHATWG.HTML.Page(
                    #"<div><span>Ann</span><span>Walks</span></div><p>up<b>hill</b><img src="/a.jpg" alt="Hill at dawn">top</p>one<br>two<ul><li>a</li><li>b</li></ul>"#
                )
                #expect(page.text == "AnnWalks uphilltop one two a b")
            }

            @Test
            func `a string that is not markup has its character references decoded`() {
                #expect(WHATWG.HTML.Page.decoded("Smith &amp; Jones <Legal>") == "Smith & Jones <Legal>")
                #expect(WHATWG.HTML.Page.collapsed("  a \n\t b  ") == "a b")
            }

            @Test
            func `microdata names a value, a size without a number counts as none and the larger plain icon wins`() {
                let page = WHATWG.HTML.Page(
                    "<meta itemprop=price content=9><link rel=icon sizes=any href=/a.png><link rel=icon sizes='x 32x32' href=/b.png>"
                )
                #expect(page.meta["price"] == "9")
                #expect(page.links.map(\.size) == [.zero, 32])
                #expect(page.icon(at: WHATWG.URL(parsing: "https://example.com/")!)?.description == "https://example.com/b.png")
                let touch = WHATWG.HTML.Page(
                    "<link rel=apple-touch-icon sizes=57x57 href=/c.png><link rel=apple-touch-icon sizes=180x180 href=/d.png>"
                )
                #expect(touch.icon(at: WHATWG.URL(parsing: "https://example.com/")!)?.description == "https://example.com/d.png")
            }

            @Test
            func `nothing is invented from an empty or broken page`() {
                for html in ["", "<html", "<<<>>>", "<title>   </title>", "<meta name=description content='  '>"] {
                    let page = WHATWG.HTML.Page(html)
                    #expect(page.title == nil && page.meta.isEmpty && page.links.isEmpty && page.anchors.isEmpty && page.data.isEmpty, "\(html)")
                }
            }
        }
    }
#endif
