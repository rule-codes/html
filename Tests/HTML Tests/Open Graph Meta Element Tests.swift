#if OgpMeOpenGraph
    import HTML
    import HTML_Open_Graph
    import Ogp_Open_Graph
    import Testing
    import WHATWG_HTML_Tokenizer

    enum `Open Graph Meta Element Tests` {}

    extension `Open Graph Meta Element Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }
    }

    extension `Open Graph Meta Element Tests` {
        /// A website with an image, an address and its locales.
        static func website(
            locale: Ogp.OpenGraph.Locale,
            alternates: [Ogp.OpenGraph.Locale]
        ) throws(IETF.RFC.`3986`.Error) -> Ogp.OpenGraph.Object {
            Ogp.OpenGraph.Object(
                title: "The Rock",
                kind: .website,
                images: [
                    Ogp.OpenGraph.Image(
                        try uri("https://example.com/rock.jpg"),
                        width: 400,
                        height: 300,
                        alt: "A shiny red apple with a bite taken out"
                    )
                ],
                url: try uri("https://www.imdb.com/title/tt0117500/"),
                locale: locale,
                alternateLocales: alternates
            )
        }
    }

    extension `Open Graph Meta Element Tests` {
        static func uri(_ string: String) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI(string)
        }

        /// Reads the `property` and `content` of each `meta` start tag of the markup, in order.
        static func pairs(_ markup: String) -> [Ogp.OpenGraph.Pair] {
            var tokenizer = HTML.Tokenizer(markup)
            var pairs: [Ogp.OpenGraph.Pair] = []
            while let token = tokenizer.next() {
                guard case .start(let tag) = token, tag.name == "meta" else { continue }
                guard let property = tag[attribute: "property"] else { continue }
                guard let content = tag[attribute: "content"] else { continue }
                pairs.append(Ogp.OpenGraph.Pair(property, content))
            }
            return pairs
        }

        /// The object's elements, rendered in a `head`.
        static func rendered(_ object: Ogp.OpenGraph.Object) throws(HTML.Context.Configuration.Error) -> String {
            try String(HTML.Head.Element { HTML.Meta.Element.ogp(object) })
        }

        /// Reads the elements of rendered markup back to an object.
        static func reread(_ markup: String) throws(Ogp.OpenGraph.Error) -> Ogp.OpenGraph.Object {
            try Ogp.OpenGraph.Object(pairs: pairs(markup))
        }
    }

    extension `Open Graph Meta Element Tests`.Test.Unit {
        @Test
        func `One pair`() throws {
            let rendered = try String(HTML.Meta.Element.ogp(Ogp.OpenGraph.Pair("og:title", "The Rock")))
            #expect(rendered == #"<meta property="og:title" content="The Rock">"#)
        }

        @Test
        func `An object, with structured properties after their parent`() throws {
            let object = try `Open Graph Meta Element Tests`.website(
                locale: try Ogp.OpenGraph.Locale("en_GB"),
                alternates: [try Ogp.OpenGraph.Locale("fr_FR"), try Ogp.OpenGraph.Locale("es_ES")]
            )
            let rendered = try String(HTML.Head.Element { HTML.Meta.Element.ogp(object) })
            #expect(
                rendered
                    == #"<head><meta property="og:title" content="The Rock"><meta property="og:type" content="website"><meta property="og:image" content="https://example.com/rock.jpg"><meta property="og:image:width" content="400"><meta property="og:image:height" content="300"><meta property="og:image:alt" content="A shiny red apple with a bite taken out"><meta property="og:url" content="https://www.imdb.com/title/tt0117500/"><meta property="og:locale" content="en_GB"><meta property="og:locale:alternate" content="fr_FR"><meta property="og:locale:alternate" content="es_ES"></head>"#
            )
        }

        @Test
        func `The elements of a website parse back to the same object`() throws {
            let object = try `Open Graph Meta Element Tests`.website(
                locale: try Ogp.OpenGraph.Locale("en_GB"),
                alternates: [try Ogp.OpenGraph.Locale("fr_FR"), try Ogp.OpenGraph.Locale("es_ES")]
            )
            #expect(try `Open Graph Meta Element Tests`.reread(`Open Graph Meta Element Tests`.rendered(object)) == object)
        }

        @Test
        func `The elements of an article parse back to the same object`() throws {
            let uri = `Open Graph Meta Element Tests`.uri
            let object = Ogp.OpenGraph.Object(
                title: "Open Graph in Swift",
                kind: .article(
                    Ogp.OpenGraph.Article(
                        publishedTime: try ISO.`8601`.DateTime("2026-11-30T09:15:00Z"),
                        modifiedTime: try ISO.`8601`.DateTime("2026-12-01T10:00:00Z"),
                        authors: [try uri("https://example.com/authors/a")],
                        section: "Technology",
                        tags: ["swift", "html"]
                    )
                ),
                images: [
                    Ogp.OpenGraph.Image(
                        try uri("http://example.com/a.png"),
                        secureURL: try uri("https://example.com/a.png"),
                        type: try IETF.RFC.`2045`.ContentType("image/png"),
                        width: 1200,
                        height: 630,
                        alt: "First"
                    ),
                    Ogp.OpenGraph.Image(try uri("https://example.com/b.png"), alt: "Second"),
                ],
                url: try uri("https://example.com/blog/open-graph?a=1&b=2"),
                description: "How a page describes itself.",
                determiner: .an,
                locale: try Ogp.OpenGraph.Locale("en_US"),
                alternateLocales: [try Ogp.OpenGraph.Locale("nl_NL")],
                siteName: "Example",
                audio: [
                    Ogp.OpenGraph.Audio(
                        try uri("https://example.com/a.mp3"),
                        type: try IETF.RFC.`2045`.ContentType("audio/mpeg")
                    )
                ],
                videos: [
                    Ogp.OpenGraph.Video(
                        try uri("https://example.com/a.mp4"),
                        type: try IETF.RFC.`2045`.ContentType("video/mp4"),
                        width: 1280,
                        height: 720
                    )
                ]
            )
            #expect(try `Open Graph Meta Element Tests`.reread(`Open Graph Meta Element Tests`.rendered(object)) == object)
        }
    }

    extension `Open Graph Meta Element Tests`.Test.`Edge Case` {
        @Test
        func `A quotation mark and an ampersand are escaped in the content`() throws {
            let rendered = try String(
                HTML.Meta.Element.ogp(Ogp.OpenGraph.Pair("og:title", #"Tom & "Jerry""#))
            )
            #expect(
                rendered == #"<meta property="og:title" content="Tom &amp; &quot;Jerry&quot;">"#
            )
        }

        @Test
        func `A quotation mark and an ampersand are escaped in the property`() throws {
            let rendered = try String(HTML.Meta.Element.ogp(Ogp.OpenGraph.Pair(#"a&"b"#, "c")))
            #expect(rendered == #"<meta property="a&amp;&quot;b" content="c">"#)
        }

        @Test
        func `Escaped text parses back to the same object`() throws {
            let uri = `Open Graph Meta Element Tests`.uri
            let object = Ogp.OpenGraph.Object(
                title: #"Tom & "Jerry" <live> it's &amp;"#,
                kind: .website,
                images: [
                    Ogp.OpenGraph.Image(try uri("https://example.com/a.png?x=1&y=2"), alt: #"A "cat" & a mouse"#)
                ],
                url: try uri("https://example.com/?q=1&r=2"),
                description: #"<meta property="og:title" content="x">"#,
                siteName: "R&D"
            )
            #expect(try `Open Graph Meta Element Tests`.reread(`Open Graph Meta Element Tests`.rendered(object)) == object)
        }
    }
#endif
