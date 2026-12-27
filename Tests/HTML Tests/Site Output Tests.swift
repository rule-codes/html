#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import IETF_BCP_47
    import Testing

    @Suite struct `Site Output Tests` {

        private func glyph(_ size: Int, _ content: String) -> String {
            #"<svg stroke-linejoin="round" aria-hidden="true" stroke-linecap="round" stroke-width="2" stroke="currentColor" fill="none" viewBox="0 0 24 24" height="\#(size)" width="\#(size)">"#
                + content + "</svg>"
        }

        @Test
        func `each glyph is drawn whole`() throws {
            let glyphs: [(HTML.Drawing, Int, String)] = [
                (HTML.Site.Glyph.side, 20, #"<rect rx="3" height="16" width="18" y="4" x="3"/><path d="M9 4v16"/>"#),
                (HTML.Site.Glyph.person, 16, #"<circle r="4" cy="8" cx="12"/><path d="M4 21c0-4 3.6-7 8-7s8 3 8 7"/>"#),
                (HTML.Site.Glyph.glass, 20, #"<circle r="7" cy="11" cx="11"/><path d="M21 21l-4.3-4.3"/>"#),
                (HTML.Site.Glyph.screen, 14, #"<rect rx="2" height="12" width="18" y="4" x="3"/><path d="M8 20h8M12 16v4"/>"#),
                (
                    HTML.Site.Glyph.sun, 14,
                    #"<circle r="4" cy="12" cx="12"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/>"#
                ),
                (HTML.Site.Glyph.moon, 14, #"<path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z"/>"#),
                (HTML.Site.Glyph.leave, 16, #"<path d="M9 21H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h3"/><path d="M16 17l5-5-5-5M21 12H9"/>"#),
                (
                    HTML.Site.Glyph.help, 18,
                    #"<circle r="9" cy="12" cx="12"/><path d="M9.500 9.500a2.500 2.500 0 1 1 3.700 2.200c-.800.450-1.200 1-1.200 1.800M12 17h.010"/>"#
                ),
                (HTML.Site.Glyph.previous, 18, #"<path d="M15 6l-6 6 6 6"/>"#),
                (HTML.Site.Glyph.next, 18, #"<path d="M9 6l6 6-6 6"/>"#),
                (HTML.Site.Glyph.chevron, 14, #"<path d="M9 6l6 6-6 6"/>"#),
                (HTML.Site.Glyph.sliders, 18, #"<path d="M4 7h8M16 7h4M4 17h4M12 17h8"/><circle r="2" cy="7" cx="14"/><circle r="2" cy="17" cx="10"/>"#),
                (HTML.Site.Glyph.close, 18, #"<path d="M6 6l12 12M18 6L6 18"/>"#),
            ]
            for (drawing, size, content) in glyphs {
                let text = try String(drawing)
                #expect(text == glyph(size, content))
            }
        }

        @Test
        func `a bar opens the sidebar, and holds its title and what trails it`() throws {
            let strip = try String(
                HTML.Site.Bar.Strip(open: "Open") {
                    HTML.b { "Title" }
                } trailing: {
                    HTML.i { "End" }
                }
            )
            #expect(
                strip
                    == #"<header class="site-bar"><button class="site-icon site-burger" type="button" data-site-side aria-label="Open" aria-controls="site-side" aria-expanded="false">"#
                    + (try String(HTML.Site.Glyph.side)) + "</button><b>Title</b><i>End</i></header>"
            )
        }

        @Test
        func `the finder holds its field, its list and the keys it answers to`() throws {
            let finder = HTML.Site.Finder(
                action: "/find",
                source: "/find.json",
                recent: "Recent",
                labels: .init(name: "Find", placeholder: "Words", close: "Close", move: "move", open: "open", shut: "shut", unavailable: "Down")
            )
            let view = try String(HTML.Site.Finder.View(finder))
            let expected =
                #"<dialog class="site-finder" id="site-finder" aria-label="Find"><form class="site-fhead" method="get" action="/find" role="search">"#
                + (try String(HTML.Site.Glyph.glass))
                + #"<input type="search" name="q" role="combobox" aria-label="Words" aria-controls="site-finder-list" aria-expanded="false" aria-autocomplete="list" autocomplete="off" spellcheck="false" placeholder="Words">"#
                + #"<button class="site-fclose" type="button" aria-label="Close">"# + (try String(HTML.Site.Glyph.close)) + "</button></form>"
                + #"<div class="site-fbody" data-src="/find.json">"#
                + (try String(HTML.Site.Finder.Heading("Recent").class(HTML.Site.Class.frecent).attribute("hidden", "")))
                + #"<p class="site-fline" hidden></p><div id="site-finder-list" role="listbox" aria-labelledby="site-finder"></div><p class="site-fnone" data-unavailable="Down" hidden></p><div class="site-fbefore"></div></div>"#
                + #"<div class="site-unseen" role="status"></div>"#
                + #"<div class="site-fkeys"><span><kbd>↑</kbd> <kbd>↓</kbd> move</span><span><kbd>↩</kbd> open</span><span><kbd>esc</kbd> shut</span></div></dialog>"#
            #expect(view.hasPrefix(expected))
            #expect(view.dropFirst(expected.count).hasPrefix("<script>"))
        }

        @Test
        func `a shell closes its sidebar with a click beside it`() throws {
            let shell = try String(
                HTML.Site.Frame.Shell(close: "Close") {
                    HTML.nav { "Side" }
                } content: {
                    HTML.p { "Page" }
                }
            )
            #expect(shell.hasPrefix(#"<div class="site-shell" id="site-shell"><script>"#))
            #expect(
                shell.contains(
                    #"</script><nav>Side</nav><button class="site-scrim" type="button" tabindex="-1" data-site-shut aria-label="Close"></button><p>Page</p></div><script>"#
                )
            )
        }

        @Test
        func `a menu of filters marks the option that is chosen`() throws {
            let menu = try String(HTML.Site.Gallery.Filters.Menu("Order", options: [.init("Name", to: "/a", chosen: true), .init("Date", to: "/b")]))
            #expect(
                menu
                    == #"<details class="site-chooser" name="\#(HTML.Site.Gallery.Filters.group)"><summary>Order</summary><ul><li><a aria-current="true" href="/a">Name</a></li><li><a href="/b">Date</a></li></ul></details>"#
            )
        }

        @Test
        func `a row shows its facts only where it has some, and a folded one shows that it opens`() throws {
            let shown = try String(HTML.Site.Row("Title", facts: ["one", "two"]) { HTML.p { "Text" } })
            #expect(
                shown
                    == #"<li class="site-item"><span class="site-headline"><span class="site-heading">Title</span><span class="site-facts"><span>one</span><span>two</span></span></span><p>Text</p></li>"#
            )
            let folded = try String(HTML.Site.Row("Title", opening: .folded(group: "g")) { HTML.p { "Text" } })
            #expect(
                folded
                    == #"<li class="site-item"><details name="g"><summary><span class="site-headline"><span class="site-heading">Title</span></span><span class="site-more" aria-hidden="true">⌄</span></summary><div class="site-opened"><p>Text</p></div></details></li>"#
            )
        }

        @Test
        func `a scroller has one dot for each item`() throws {
            let scroller = try String(HTML.Site.Scroller([HTML.span { "One" }, HTML.span { "Two" }], previous: "Back", next: "On"))
            #expect(
                scroller.hasSuffix(
                    #"<ul class="site-track" tabindex="0"><li><span>One</span></li><li><span>Two</span></li></ul><div class="site-dots" aria-hidden="true"><span></span><span></span></div></div>"#
                )
            )
        }

        @Test
        func `the themes offer the system's, a light and a dark one`() throws {
            let themes = try String(HTML.Site.Themes(name: "Theme", system: "System", light: "Light", dark: "Dark"))
            #expect(
                themes
                    == #"<span class="site-themes" role="group" aria-label="Theme">"#
                    + (try String(HTML.Theme.Choice(nil, label: "System", glyph: HTML.Site.Glyph.screen)))
                    + (try String(HTML.Theme.Choice(.light, label: "Light", glyph: HTML.Site.Glyph.sun)))
                    + (try String(HTML.Theme.Choice(.dark, label: "Dark", glyph: HTML.Site.Glyph.moon))) + "</span>"
            )
        }

        @Test
        func `only the current language is marked, and only where it is shown`() throws {
            let english = try IETF.BCP.`47`.Tag("en")
            let dutch = try IETF.BCP.`47`.Tag("nl")
            let row = try String(HTML.Site.Languages([.init("English", to: "/en", in: english), .init("Nederlands", to: "/nl", in: dutch)], current: dutch))
            #expect(row == #"<span class="site-languages"><a hreflang="en" href="/en">English</a><a hreflang="nl" aria-current="true" href="/nl">Nederlands</a></span>"#)
        }

        @Test
        func `an input shows its hint and says what is wrong`() throws {
            let input = try String(HTML.Site.Input("Label", name: "n", value: "v", hint: "Help", problem: .init("Bad", prefix: "Error: ")))
            #expect(
                input
                    == #"<div class="site-input site-wrong"><label for="n">Label</label><p class="site-hint" id="n-hint">Help</p><p class="site-error" id="n-error" role="alert"><span class="site-unseen">Error: </span>Bad</p><input class="site-entry" id="n" name="n" type="text" value="v" required="required" aria-describedby="n-hint n-error" aria-invalid="true" autofocus="autofocus"></div>"#
            )
        }

        @Test
        func `a page shows its tabs only where it has some`() throws {
            let labels = HTML.Site.Sidebar.Labels(name: "Menu", toggle: "Hide", close: "Close", account: "You", guest: "Guest", absent: "Absent")
            let setting = HTML.Site.Setting(mark: .init("site", to: "/"), labels: labels)
            let tabs = [HTML.Site.Link("One", to: "/one")]
            let english = try IETF.BCP.`47`.Tag("en")
            let chips = try String(HTML.Site.Chips(tabs, current: "/one"))
            let page = try String(HTML.Site.Page(setting, title: "T", language: english, current: "/one", tabs: tabs) { HTML.Empty() })
            #expect(page.contains(chips + "<h1>T</h1>"))
            let bare = try String(HTML.Site.Page(setting, title: "T", language: english) { HTML.Empty() })
            #expect(!bare.contains(try String(HTML.Site.Chips([]))))
        }

        @Test
        func `a search names its keys only where the finder answers to them`() throws {
            let labels = HTML.Site.Sidebar.Labels(name: "Menu", toggle: "Hide", close: "Close", account: "You", guest: "Guest", absent: "Absent")
            let sidebar = HTML.Site.Sidebar(mark: .init("site", to: "/"), search: .init("Search", to: "/find"), labels: labels)
            let found = try String(HTML.Site.Sidebar.View(sidebar, finds: true))
            #expect(found.ranges(of: "<kbd>⌘K</kbd>").count == 2)
            #expect(!(try String(HTML.Site.Sidebar.View(sidebar))).contains("⌘K"))
        }
    }
#endif
