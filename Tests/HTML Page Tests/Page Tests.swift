#if WhatwgUrl
    import HTML
    import HTML_Page
    import IETF_RFC_5646
    import Ordinal
    import Testing
    import WHATWG_HTML
    import WHATWG_URL

    extension HTML.Page {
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
                let page = HTML.Page(Self.full)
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
                let page = HTML.Page(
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
                #expect(HTML.Page(Self.full).icon(at: Self.base)?.description == "https://example.com/touch.png")
                let plain = HTML.Page(#"<link rel="shortcut icon" href="icon.png"><link rel="icon" href="big.png" sizes="64x64 any">"#)
                #expect(plain.icon(at: WHATWG.URL(parsing: "https://example.com/en/")!)?.description == "https://example.com/en/big.png")
                #expect(HTML.Page("<p>none</p>").icon(at: Self.base) == nil)
            }

            @Test
            func `a link is found by a word in its address or its text`() {
                let page = HTML.Page(Self.full)
                #expect(page.link(saying: ["Terms"], at: Self.base)?.description == "https://example.com/terms-of-service")
                #expect(page.link(saying: ["privacy"], at: Self.base)?.description == "https://example.com/privacy")
                #expect(page.link(saying: ["cookies"], at: Self.base) == nil)
            }

            @Test
            func `a fragment, an empty address or another scheme is no link`() {
                #expect(HTML.Page.resolved(.init("#top"), at: Self.base) == nil)
                #expect(HTML.Page.resolved(.init(""), at: Self.base) == nil)
                #expect(HTML.Page.resolved(.init("mailto:hello@example.com"), at: Self.base) == nil)
                #expect(HTML.Page.resolved(.init("javascript:void(0)"), at: Self.base) == nil)
            }

            @Test
            func `a character reference is decoded once, and what noscript and template hold is left out`() {
                let page = HTML.Page(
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
                let page = HTML.Page(
                    #"<div><span>Ann</span><span>Walks</span></div><p>up<b>hill</b><img src="/a.jpg" alt="Hill at dawn">top</p>one<br>two<ul><li>a</li><li>b</li></ul>"#
                )
                #expect(page.text == "AnnWalks uphilltop one two a b")
            }

            @Test
            func `a string that is not markup has its character references decoded`() {
                #expect(HTML.Page.decoded("Smith &amp; Jones <Legal>") == "Smith & Jones <Legal>")
                #expect(HTML.Page.collapsed("  a \n\t b  ") == "a b")
            }

            @Test
            func `microdata names a value, a size without a number counts as none and the larger plain icon wins`() {
                let page = HTML.Page(
                    "<meta itemprop=price content=9><link rel=icon sizes=any href=/a.png><link rel=icon sizes='x 32x32' href=/b.png>"
                )
                #expect(page.meta["price"] == "9")
                #expect(page.links.map(\.size) == [.zero, 32])
                #expect(page.icon(at: WHATWG.URL(parsing: "https://example.com/")!)?.description == "https://example.com/b.png")
                let touch = HTML.Page(
                    "<link rel=apple-touch-icon sizes=57x57 href=/c.png><link rel=apple-touch-icon sizes=180x180 href=/d.png>"
                )
                #expect(touch.icon(at: WHATWG.URL(parsing: "https://example.com/")!)?.description == "https://example.com/d.png")
            }

            @Test
            func `nothing is invented from an empty or broken page`() {
                for html in ["", "<html", "<<<>>>", "<title>   </title>", "<meta name=description content='  '>"] {
                    let page = HTML.Page(html)
                    #expect(page.title == nil && page.meta.isEmpty && page.links.isEmpty && page.anchors.isEmpty && page.data.isEmpty, "\(html)")
                }
            }

            static func body(_ main: String, language: String = "en") -> String {
                "<!doctype html><html lang=\"\(language)\"><body><main><h1>Lantern</h1>\(main)</main>"
                    + "<footer>1 Example Street</footer></body></html>"
            }

            @Test
            func `inline tags neither split a word nor add a space, and blocks are those of main`() {
                let page = HTML.Page(Self.body("<p>It’s <b>so</b>, “<i>here</i>”.</p>"))
                #expect(page.text == "Lantern It’s so, “here”. 1 Example Street")
                #expect(page.blocks == ["Lantern", "It’s so, “here”."])
            }

            @Test
            func `the head and what a script or a style holds are not read`() {
                let page = HTML.Page("<title>a</title><main><p>b</p><style>c</style><script>d</script></main>")
                #expect(page.text == "b")
                #expect(page.blocks == ["b"])
            }

            @Test
            func `escaped text in pre passes`() {
                #expect(HTML.Page("<pre class=x>Peters &lt;o@p.com&gt; &amp; co</pre>").markup.isEmpty)
            }

            @Test
            func `a tag in pre is markup, to the end of its line`() {
                #expect(HTML.Page("<pre>MIT\n<a href=\"https://x\">here</a></pre>").markup == ["<a href=\"https://x\">here</a>"])
                #expect(HTML.Page("<p>é</p>\r\n<pre>MIT\r\n<b>x</b>\r\ny</pre>").markup == ["<b>x</b>"])
            }

            @Test
            func `a closing tag in pre is markup`() {
                #expect(HTML.Page("<PRE>text</b></PRE>").markup == ["</b>"])
            }

            @Test
            func `markup outside pre is none`() {
                #expect(HTML.Page("<p><a href=/>x</a></p><pre>plain</pre>").markup.isEmpty)
            }

            @Test
            func `the language is that of the html element, if it is a tag`() {
                #expect(HTML.Page("<html lang=nl>").language == .nl)
                #expect(HTML.Page("<html lang='not a tag'>").language == nil)
                #expect(HTML.Page("<p>x</p>").language == nil)
            }

            @Test
            func `headings keep their order, a script with a source is loaded and an unclosed anchor is kept`() {
                let page = HTML.Page("<h2>a</h2><h1>b</h1><script src=/a.js></script><a href=/none/>c")
                #expect(page.headings == [2, 1])
                #expect(page.loaded == [.init("/a.js")])
                #expect(page.scripts.isEmpty)
                #expect(page.anchors == [Anchor(href: .init("/none/"), text: "c")])
            }

            @Test
            func `a new line in the source splits no block, and one in pre does`() {
                #expect(HTML.Page("<main><p>a\nb</p><pre>c\nd</pre></main>").blocks == ["a b", "c", "d"])
            }

            @Test(arguments: [
                ("<main>a<p>b</p></main>", ["a", "b"]), ("<main><p>a</p>b</main>", ["a", "b"]), ("<main>a<br>b</main>", ["a b"]),
                ("<main><pre>a\nb</pre><p>c\nd</p></main>", ["a", "b", "c d"]), ("<main>a", ["a"]),
            ])
            func `a block ends where a tag of a block opens or closes, and at the end of the page`(html: String, blocks: [String]) {
                #expect(HTML.Page(html).blocks == blocks)
            }

            @Test
            func `an anchor ends where the next one opens`() {
                let page = HTML.Page("<a href=/one>one<a href=/two>two</a>")
                #expect(page.anchors == [Anchor(href: .init("/one"), text: "one"), Anchor(href: .init("/two"), text: "two")])
            }

            @Test
            func `what is still open at the end of the page is read`() {
                #expect(HTML.Page("<title>Lantern").title == "Lantern")
                #expect(HTML.Page("<pre>a\n<b>x").markup == ["<b>x"])
            }

            @Test
            func `a template in a template ends with the outer one`() {
                let page = HTML.Page("<template><template>a</template><a href=/in>b</a></template><a href=/out>c</a>")
                #expect(page.anchors == [Anchor(href: .init("/out"), text: "c")])
                #expect(page.text == "c")
            }

            @Test
            func `an object names its data as a source, and no other element does`() {
                #expect(HTML.Page("<object data=/lamp.svg></object><div data=/none></div>").sources == [.init("/lamp.svg")])
            }

            @Test
            func `a string without a reference is given back as it is`() {
                #expect(HTML.Page.decoded("<b> plain") == "<b> plain")
            }
        }
    }
#endif
