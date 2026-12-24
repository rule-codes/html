#if GoogleRobotsMetaTag
    import Google_Robots_Meta_Tag
    import HTML
    import HTML_Robots
    import Testing

    enum `Robots Meta Element Tests` {}

    extension `Robots Meta Element Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
        }
    }

    extension `Robots Meta Element Tests`.Test.Unit {
        @Test
        func `One directive`() throws {
            let rendered = try String(WHATWG.HTML.Meta.Element.robots(.init([.noindex])))
            #expect(rendered == #"<meta name="robots" content="noindex">"#)
        }

        @Test
        func `Several directives`() throws {
            let rendered = try String(WHATWG.HTML.Meta.Element.robots(.init([.noindex, .nofollow])))
            #expect(rendered == #"<meta name="robots" content="noindex, nofollow">"#)
        }

        @Test
        func `A crawler`() throws {
            let rendered = try String(
                WHATWG.HTML.Meta.Element.robots(.init(crawler: .googlebot, [.noindex, .nofollow]))
            )
            #expect(rendered == #"<meta name="googlebot" content="noindex, nofollow">"#)
        }

        @Test
        func `A limit`() throws {
            let rendered = try String(
                WHATWG.HTML.Meta.Element.robots(.init([.maxSnippet(.unlimited)]))
            )
            #expect(rendered == #"<meta name="robots" content="max-snippet:-1">"#)
        }
    }
#endif
