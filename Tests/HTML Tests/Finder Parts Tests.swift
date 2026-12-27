#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import Testing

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
        func `an option without a kind has no label, and a start state answers no words`() throws {
            let bare = try String(HTML.Site.Finder.Option("/b", name: "Beta") { HTML.Empty() })
            #expect(bare == #"<a class="site-fopt" role="option" href="/b"><span class="site-ftext"><b>Beta</b></span></a>"#)
            let start = try String(HTML.Site.Finder.Start { HTML.Empty() })
            #expect(start == #"<div class="site-fstart" data-site-finder-answer></div>"#)
        }

        @Test
        func `an option without art of its own has an empty art box before its name`() throws {
            let plain = try String(HTML.Site.Finder.Option("/g", name: "Gamma"))
            #expect(plain.contains(#"<span class="site-fart"></span><span class="site-ftext">"#))
        }

        @Test
        func `the frame's view is found by its id`() {
            #expect(HTML.Site.Frame.View<HTML.Empty>.id == "site-shell")
        }

        @Test
        func `an option with a glyph shows it before its name`() throws {
            let option = try String(HTML.Site.Finder.Option("/b", name: "Beta", glyph: HTML.Site.Glyph.help))
            #expect(option.hasPrefix(#"<a class="site-fopt" role="option" href="/b"><span class="site-fart"><svg"#))
            #expect(option.hasSuffix(#"</svg></span><span class="site-ftext"><b>Beta</b></span></a>"#))
        }
    }
#endif
