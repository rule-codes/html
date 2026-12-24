#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import HTML_SVG
    import SVG
    import Testing
    import W3C_SVG

    enum `Finder Parts Tests` {}

    extension `Finder Parts Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
        }
    }

    extension `Finder Parts Tests`.Test.Unit {
        @Test
        func `a heading has its title and what trails it`() throws {
            let plain = try String(HTML.Site.Finder.Heading("Recent"))
            let trailing = try String(HTML.Site.Finder.Heading("Recent") { HTML.span { "all" } })
            #expect(plain.contains("<p>Recent</p>"))
            #expect(trailing.contains("<span>all</span>"))
        }

        @Test
        func `pills are a list of links`() throws {
            let link = HTML.Site.Link("Home", to: "/")
            let pills = try String(
                HTML.Site.Finder.Pills {
                    HTML.Site.Finder.Pill(link)
                    HTML.Site.Finder.Pill(link) { HTML.span { "art" } }
                }
            )
            #expect(pills.hasPrefix("<ul"))
            #expect(pills.split(separator: #"href="/""#, omittingEmptySubsequences: false).count == 3)
            #expect(pills.contains("<span>art</span>"))
        }

        @Test
        func `what the finder shows first is one block`() throws {
            let start = try String(HTML.Site.Finder.Start { HTML.p { "a" } })
            #expect(start.contains("<p>a</p>"))
        }

        @Test
        func `a group with a glyph keeps it in a template and an option keeps its note's words`() throws {
            let group = try String(
                HTML.Site.Finder.Group("Pages", glyph: HTML.Drawing(svg(width: 4, height: 4) { SVG.circle(cx: 1, cy: 1, r: 1) })) {
                    HTML.Site.Finder.Option("/a", name: "Alpha", note: "First Note", words: ["extra"]) { HTML.Empty() }
                }
            )
            let bare = try String(HTML.Site.Finder.Option("/b", name: "Beta") { HTML.Empty() })
            #expect(bare.contains(#"data-k="beta""#))
            #expect(group.contains("<template"))
            #expect(group.contains(#"data-k="alpha first note extra""#))
        }

        @Test
        func `the frame's view is found by its id`() {
            #expect(HTML.Site.Frame.View<HTML.Empty>.id == "site-shell")
        }
    }
#endif
