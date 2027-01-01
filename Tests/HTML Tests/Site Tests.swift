#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import Highlighting
    import IETF_BCP_47
    import IETF_RFC_3986
    import Testing

    enum `Site Tests` {}

    extension `Site Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }

        static let labels = HTML.Site.Sidebar.Labels(
            name: "Menu",
            toggle: "Hide or show the sidebar",
            close: "Close the menu",
            account: "Your menu",
            guest: "Guest",
            absent: "Not signed in"
        )

        static let frame = HTML.Site.Frame(
            sidebar: HTML.Site.Sidebar(
                mark: .init("example", to: "/"),
                rows: [
                    .init(.init("Packages", to: "/packages"), glyph: HTML.Site.Glyph.side),
                    .init(.init("Licence", to: "/licence"), glyph: HTML.Site.Glyph.side),
                ],
                person: .guest(entrance: .init("Sign in", to: "https://id.example/sign-in")),
                menu: [.item(.init(.init("Terms", to: "/terms")))],
                labels: labels
            ),
            notice: "A notice.",
            footer: [.init("Terms", to: "/terms")]
        )
    }

    extension `Site Tests`.Test.Unit {
        @Test
        func `A site with a preview names it in Open Graph tags, and one without names none`() throws {
            var site = HTML.Site.Setting(mark: .init("census", to: "/"), labels: `Site Tests`.labels).site
            let language = try IETF.BCP.`47`.Tag("en")
            #expect(!(try String(HTML.Site.Document(site, title: "Status", language: language) { HTML.p { "Body" } })).contains("og:"))

            site.preview = .init(.init(unchecked: "https://example.org/status"), description: "Of the site.")
            let page = try String(HTML.Site.Document(site, title: "Status", language: language) { HTML.p { "Body" } })
            #expect(page.contains(#"<meta property="og:title" content="Status">"#))
            #expect(page.contains(#"<meta property="og:description" content="Of the site.">"#))
            #expect(page.contains(#"<meta property="og:type" content="website">"#))
            #expect(page.contains(#"<meta property="og:url" content="https://example.org/status">"#))

            let described = try String(HTML.Site.Document(site, title: "Status", description: "Of the page.", language: language) { HTML.p { "Body" } })
            #expect(described.contains(#"<meta property="og:description" content="Of the page.">"#))
        }

        @Test
        func `An indexed page names the canonical address where its preview says so`() throws {
            var site = HTML.Site.Setting(mark: .init("census", to: "/"), labels: `Site Tests`.labels).site
            let language = try IETF.BCP.`47`.Tag("en")
            let link = #"<link rel="canonical" href="https://example.org/status">"#

            site.preview = .init(.init(unchecked: "https://example.org/status"))
            #expect(!(try String(HTML.Site.Document(site, title: "Status", language: language) { HTML.p { "Body" } })).contains("canonical"))

            site.preview?.canonical = true
            #expect(try String(HTML.Site.Document(site, title: "Status", language: language) { HTML.p { "Body" } }).contains(link))
            #expect(!(try String(HTML.Site.Document(site, title: "Status", language: language, indexing: .noindex) { HTML.p { "Body" } })).contains("canonical"))
        }

        @Test
        func `A page has the document, the frame, the tabs, the title and the content`() throws {
            let setting = HTML.Site.Setting(mark: .init("census", to: "/"), labels: `Site Tests`.labels)
            let page = try String(
                HTML.Site.Page(setting, title: "Status", language: try IETF.BCP.`47`.Tag("en"), current: "/status", tabs: [.init("Status", to: "/status")]) {
                    HTML.p { "Body" }
                }
            )
            #expect(page.contains("<title>Status · census</title>"))
            #expect(page.contains(#"aria-current="page""#))
            #expect(page.contains("<h1>Status</h1><p>Body</p>"))
        }

        @Test
        func `A frame draws the sidebar, the navigation bar, the content in its column and the footer`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame, current: "/licence") { HTML.p { "Content" } })
            #expect(page.contains(#"<div class="site-shell" id="site-shell">"#))
            #expect(page.contains(#"<nav class="site-side" id="site-side" aria-label="Menu">"#))
            #expect(page.contains(#"<a class="site-mark" href="/">example</a>"#))
            #expect(page.contains(#"<a class="site-row" href="/packages">"#))
            #expect(page.contains(#"<a class="site-row site-on" aria-current="page" href="/licence">"#))
            #expect(page.contains("<span>Licence</span>"))
            #expect(page.contains(#"<header class="site-bar">"#))
            #expect(page.contains(#"<main class="site-main"><p>Content</p></main>"#))
            #expect(page.contains(#"<footer class="site-footer"><p>A notice.</p><p><a href="/terms">Terms</a></p></footer>"#))
        }

        @Test
        func `A frame holds its two scripts as written, the first before the sidebar and the second after the page`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame) { HTML.Empty() })
            let restoring = "<script>" + HTML.Site.Frame.Script.restoring.rawValue + "</script>"
            let parts = page.split(separator: restoring, omittingEmptySubsequences: false)
            #expect(parts.count == 2)
            #expect(parts.first?.contains("<nav ") == false)
            #expect(page.hasSuffix("</footer></div></div><script>" + HTML.Site.Frame.Script.source.rawValue + "</script>"))
        }

        @Test
        func `A wide frame widens the content and the footer`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame, width: .wide) { HTML.Empty() })
            #expect(page.contains(#"class="site-main site-wide""#))
            #expect(page.contains(#"class="site-footer site-wide""#))
        }

        @Test
        func `A guest has a name, the way to sign in at the foot and in the bar, and a menu with the site's links`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame) { HTML.Empty() })
            #expect(page.contains("<b>Guest</b><small>Not signed in</small>"))
            #expect(page.contains(#"popovertarget="site-menu""#))
            #expect(page.contains(#"<a class="site-pill" href="https://id.example/sign-in">Sign in</a>"#))
            #expect(page.split(separator: #"<a class="site-pill" href="https://id.example/sign-in">Sign in</a>"#, omittingEmptySubsequences: false).count == 3)
            #expect(page.contains(#"id="site-menu" popover"#))
        }

        @Test
        func `A member has a name, the address at the top of the menu and a form that leads out`() throws {
            var frame = `Site Tests`.frame
            frame.sidebar.person = .member(
                .init(
                    name: "Ada",
                    account: .init("Account", to: "https://id.example/account"),
                    exit: .init("Sign out", action: "https://id.example/sign-out", fields: [.init(name: "return", value: "/")])
                )
            )
            let page = try String(HTML.Site.Frame.View(frame) { HTML.Empty() })
            #expect(page.contains("<b>Ada</b>"))
            #expect(page.contains(#"<div class="site-who">Ada</div><hr><a href="/terms">Terms</a><hr><form"#))
            #expect(page.contains(#"action="https://id.example/sign-out""#))
            #expect(page.contains(#"name="return""#))
            #expect(page.contains("Sign out</button>"))
            #expect(HTML.Site.Bar(frame.sidebar).trailing == .init("Account", to: "https://id.example/account"))
        }

        @Test
        func `The account button shows a member's picture, else the initial, and a guest's icon`() throws {
            var member = HTML.Site.Person.Member(
                name: "ada",
                account: .init("Account", to: "https://id.example/account"),
                exit: .init("Sign out", action: "https://id.example/sign-out")
            )
            var frame = `Site Tests`.frame
            #expect(try String(HTML.Site.Frame.View(frame) { HTML.Empty() }).contains(#"<span class="site-avatar" aria-hidden="true"><svg"#))
            frame.sidebar.person = .member(member)
            #expect(try String(HTML.Site.Frame.View(frame) { HTML.Empty() }).contains(#"<span class="site-avatar" aria-hidden="true">A</span>"#))
            member.picture = "https://pictures.example/ada.png"
            frame.sidebar.person = .member(member)
            let page = try String(HTML.Site.Frame.View(frame) { HTML.Empty() })
            #expect(page.contains(#"<img src="https://pictures.example/ada.png" alt referrerpolicy="no-referrer">"#))
        }

        @Test
        func `Chips mark the link the reader is on`() throws {
            let chips = try String(HTML.Site.Chips([.init("Packages", to: "/packages"), .init("Status", to: "/status")], current: "/status"))
            #expect(chips == #"<nav class="site-chips"><a href="/packages">Packages</a><a aria-current="page" href="/status">Status</a></nav>"#)
        }

        @Test
        func `A table says each column's head once above and once on every cell`() throws {
            let table = try String(
                HTML.Site.Table(["Package", "Build"]) {
                    HTML.tr {
                        HTML.Site.Cell("Package") { "buffer" }
                        HTML.Site.Cell("Build") { "passes" }
                    }
                }
            )
            #expect(table.contains(#"<table class="site-table">"#))
            #expect(table.contains(#"<th scope="col">Package</th>"#))
            #expect(table.contains(#"<td data-head="Build">passes</td>"#))
        }

        @Test
        func `A block of code keeps its text and escapes it`() throws {
            let code = try String(HTML.Site.Code("let a = b < c"))
            #expect(code == #"<div class="site-snippet"><pre class="site-code"><code>let a = b &lt; c</code></pre></div>"#)
        }

        @Test
        func `A highlighted block of code draws each word in a span named by its role, and plain words as text`() throws {
            let code = try String(
                HTML.Site.Code(
                    "let a = 1\nb",
                    lines: [
                        [.init(text: "let", role: .keyword), .init(text: " a = ", role: .plain), .init(text: "1", role: .number)],
                        [.init(text: "b", role: .systemMember)],
                    ]
                )
            )
            #expect(code.contains(#"<code><span class="site-syntax-keyword">let</span> a = <span class="site-syntax-number">1</span>"#))
            #expect(code.contains("\n" + #"<span class="site-syntax-member">b</span></code>"#))
        }

        @Test
        func `A block of code with copy has an icon button named by its tooltip`() throws {
            let code = try String(HTML.Site.Code("swift build", copy: "Copy", copied: "Copied"))
            #expect(code.contains(#"aria-label="Copy""#))
            #expect(code.contains(#"data-copy="swift build""#))
            #expect(code.contains(#"data-copied="Copied""#))
            #expect(code.contains(#"<span class="site-sheets"></span>"#))
            #expect(code.contains(#"aria-hidden="true""#))
        }

        @Test
        func `A titled grid scroller puts its heading beside the arrows`() throws {
            let scroller = try String(HTML.Site.Scroller([HTML.span { "One" }], title: "Featured", layout: .grid, previous: "Back", next: "On"))
            #expect(scroller.contains(#"class="site-scroller site-grid""#))
            #expect(scroller.contains(#"<div class="site-headed"><h2>Featured</h2><span class="site-arrows">"#))
            let plain = try String(HTML.Site.Scroller([HTML.span { "One" }], previous: "Back", next: "On"))
            #expect(plain.contains(#"class="site-scroller""#))
            #expect(!plain.contains("site-headed"))
        }

        @Test
        func `Slides show each block of code under a title that links to its source`() throws {
            let slides = try String(
                HTML.Site.Slides([.init("A query", to: "https://example.com/sql", code: "let a = 1")], copy: "Copy", previous: "Back", next: "On")
            )
            #expect(slides.contains("data-scroller"))
            #expect(slides.contains(#"class="site-scroller""#))
            #expect(slides.contains(#"aria-label="Back""#))
            #expect(slides.contains(#"data-scroll="1""#))
            #expect(slides.contains(#"<figcaption><a href="https://example.com/sql">A query</a></figcaption>"#))
            #expect(slides.contains("let a = 1"))
        }

        @Test
        func `A sidebar with a logo and a search draws each, and a row shows its keys`() throws {
            var sidebar = HTML.Site.Sidebar(
                mark: .init("example", to: "/"),
                logo: HTML.Site.Glyph.screen,
                search: .init("Search", to: "/find"),
                rows: [.init(.init("New", to: "/new"), glyph: HTML.Site.Glyph.sun, keys: "N", hook: "data-new", on: true)],
                person: .guest(entrance: .init("Sign in", to: "/sign-in")),
                labels: .init(name: "Menu", toggle: "Hide", close: "Close", account: "You", guest: "Guest", absent: "Not signed in")
            )
            let page = try String(HTML.Site.Sidebar.View(sidebar))
            #expect(page.contains(#"<span class="site-logo">"#))
            #expect(page.contains(#"<span class="site-word">example</span>"#))
            #expect(page.contains(#"data-site-search"#))
            #expect(page.contains(#"<a class="site-row site-trail" href="/find">"#))
            #expect(page.contains(#"<a class="site-row site-on" aria-current="page" data-new href="/new">"#))
            #expect(page.contains("<kbd>N</kbd>"))
            #expect(page.contains(#"<span class="site-tip" aria-hidden="true">Hide<kbd>⇧⌘S</kbd></span>"#))
            #expect(!page.contains(HTML.Site.Finder.hook))
            sidebar.search = nil
            let plain = try String(HTML.Site.Sidebar.View(sidebar))
            #expect(!plain.contains("data-site-search"))
        }

        @Test
        func `The frame's style holds the theme, the parts and the frame, and names no color but the black of a shadow`() {
            let text = HTML.Site.Frame.Sheet.text(HTML.Theme(palette: `Theme Tests`.palette))
            #expect(text.contains("--page:#ffffff"))
            #expect(text.contains(".site-side"))
            #expect(text.contains("max-width:46rem"))
            #expect(text.contains(".site-wide"))
            #expect(text.contains("max-width:72rem"))
            #expect(text.contains(".site-table{display:block;overflow-x:auto}"))
            #expect(text.contains(".site-table td{overflow-wrap:normal}"))
            #expect(text.contains("@media (max-width: 640px)"))
            #expect(text.contains("@media (max-width: 760px)"))
            #expect(text.contains("@media (min-width: 761px)"))
            #expect(text.contains(".site-finder"))
            #expect(text.contains(".site-setrow"))
            let rules = [
                HTML.Site.Sheet.base, HTML.Site.Sheet.parts, HTML.Site.Frame.Sheet.shell, HTML.Site.Frame.Sheet.railed, HTML.Site.Frame.Sheet.drawn,
                HTML.Site.Frame.Sheet.finder, HTML.Site.Frame.Sheet.settings,
            ]
            .map(\.description).joined()
            #expect(!rules.contains("#"))
            #expect(!rules.replacing("rgba(0, 0, 0,", with: "").contains("rgb"))
        }
    }

    extension `Site Tests`.Test.Unit {
        @Test
        func `A setting of its own has the plain theme, the frame's style and a sidebar with only the mark`() {
            let setting = HTML.Site.Setting(mark: .init("census", to: "/"), labels: `Site Tests`.labels)
            #expect(setting.site.theme == .plain)
            #expect(setting.site.style == .inline(HTML.Site.Frame.Sheet.text(.plain)))
            #expect(setting.frame == HTML.Site.Frame(sidebar: .init(mark: .init("census", to: "/"), labels: `Site Tests`.labels)))
        }
    }

    extension `Site Tests`.Test.`Edge Case` {
        @Test
        func `A sidebar without a person draws no foot, and a frame without a notice or links an empty footer`() throws {
            let frame = HTML.Site.Frame(sidebar: .init(mark: .init("example", to: "/"), labels: `Site Tests`.labels))
            let page = try String(HTML.Site.Frame.View(frame) { HTML.Empty() })
            #expect(!page.contains("site-foot\""))
            #expect(!page.contains("site-menu"))
            #expect(page.contains(#"<footer class="site-footer"></footer>"#))
            #expect(HTML.Site.Bar(frame.sidebar).trailing == nil)
        }
    }
    extension `Site Tests` {
        static let finder = HTML.Site.Finder(
            action: "/packages",
            value: "buf",
            kept: [.init(name: "layer", value: "atoms")],
            source: "/finder?v=1a2b",
            labels: .init(name: "Search", placeholder: "Search the packages", close: "Close", move: "to move", open: "to open", shut: "to close", unavailable: "Offline")
        )
    }

    extension `Site Tests`.Test.Unit {
        @Test
        func `A frame with a finder holds its dialog and script after the shell, and its search opens it with ⌘K`() throws {
            var frame = `Site Tests`.frame
            frame.sidebar.search = .init("Search", to: "/packages")
            frame.finder = `Site Tests`.finder
            let page = try String(HTML.Site.Frame.View(frame) { HTML.Empty() })
            #expect(page.contains(#"<dialog class="site-finder" id="site-finder" aria-label="Search">"#))
            #expect(page.contains(#"data-src="/finder?v=1a2b""#))
            #expect(page.contains(#"<form class="site-fhead" method="get" action="/packages" role="search">"#))
            #expect(page.contains(#"value="buf""#))
            #expect(page.contains(#"<input type="hidden" name="layer" value="atoms">"#))
            #expect(page.contains(#"data-site-finder aria-label="Search" aria-keyshortcuts="Meta+K Control+K""#))
            #expect(page.contains("<kbd>⌘K</kbd>"))
            let before = page.split(separator: "<dialog", omittingEmptySubsequences: false)
            #expect(before.count == 2)
            #expect(before.first?.hasSuffix("<script>" + HTML.Site.Frame.Script.source.rawValue + "</script>") == true)
            #expect(page.hasSuffix("</dialog><script>" + HTML.Site.Finder.Script.source.rawValue + "</script>"))
        }

        @Test
        func `An answer carries the mark and its words, then its rows and what it says without any`() throws {
            let answer = try String(
                HTML.Site.Finder.Answer(words: #"a "b""#, none: "Nothing found") {
                    HTML.Site.Finder.Option("/packages/buffer", name: "Buffer", note: "Bytes in a row", kind: "Package") { HTML.Empty() }
                }
            )
            #expect(answer.hasPrefix(#"<div data-site-finder-answer="a &quot;b&quot;"><a class="site-fopt" role="option" href="/packages/buffer">"#))
            #expect(answer.contains(#"<span class="site-ftext"><b>Buffer</b><small>Bytes in a row</small></span><span class="site-fkind">Package</span></a>"#))
            #expect(answer.hasSuffix(#"<p class="site-fnone">Nothing found</p></div>"#))
        }

        @Test
        func `A line of an answer stands above its rows, escaped, and takes the place of the nothing text`() throws {
            let rows = try String(
                HTML.Site.Finder.Answer(words: "nmae", none: "Nothing found", line: "No <nmae>. Nearest:") {
                    HTML.Site.Finder.Option("/a", name: "name") { HTML.Empty() }
                }
            )
            #expect(rows.hasPrefix(#"<div data-site-finder-answer="nmae"><p class="site-fline">No &lt;nmae&gt;. Nearest:</p><a class="site-fopt""#))
            #expect(!rows.contains("Nothing found"))
            let bare = try String(HTML.Site.Finder.Answer(words: "zz", none: "Nothing found", line: "Try fewer words.") { HTML.Empty() })
            #expect(bare == #"<div data-site-finder-answer="zz"><p class="site-fline">Try fewer words.</p></div>"#)
        }

        @Test
        func `The finder's list is empty until the panel asks, and recent items have a place only when the site sets them`() throws {
            var finder = `Site Tests`.finder
            let dialog = try String(HTML.Site.Finder.View(finder))
            #expect(dialog.contains(#"aria-controls="site-finder-list""#))
            #expect(dialog.contains(#"<div id="site-finder-list" role="listbox" aria-labelledby="site-finder"></div>"#))
            #expect(dialog.contains(#"<p class="site-fnone" data-unavailable="Offline" hidden></p>"#))
            #expect(dialog.contains(#"<div class="site-unseen" role="status"></div>"#))
            #expect(!dialog.contains(#"class="site-frecent""#))
            finder.recent = "Recent"
            let recent = try String(HTML.Site.Finder.View(finder))
            #expect(recent.contains(#"<div class="site-fhd site-frecent" hidden><p>Recent</p></div>"#))
            #expect(HTML.Site.Frame.Sheet.text(.plain).contains(".site-frecent[hidden]{display:none}"))
        }

        @Test
        func `The finder shows a magnifying glass before its field, hidden from assistive technology`() throws {
            let dialog = try String(HTML.Site.Finder.View(`Site Tests`.finder))
            let glyph = try String(HTML.Site.Glyph.glass)
            #expect(glyph.contains(#"aria-hidden="true""#))
            #expect(dialog.contains(#"role="search">\#(glyph)<input"#))
            #expect(HTML.Site.Frame.Sheet.text(.plain).contains(".site-fhead>svg{flex:none}"))
        }

        @Test
        func `The account button names the person it shows and what it opens`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame) { HTML.Empty() })
            #expect(page.contains(#"aria-label="Guest, Not signed in, Your menu""#))
        }

        @Test
        func `The finder's script finds the list, the options and its controls by the kit's own names`() {
            let script = HTML.Site.Finder.Script.source.rawValue
            for name in [HTML.Site.Finder.id, "[" + HTML.Site.Finder.hook + "]"]
                + [
                    HTML.Site.Class.fbody, HTML.Site.Class.fbefore, HTML.Site.Class.frecent, HTML.Site.Class.fnone, HTML.Site.Class.fline,
                    HTML.Site.Class.fopt, HTML.Site.Class.fclose,
                ].map({ "." + $0.rawValue })
            {
                #expect(script.contains("\"" + name + "\""), "\(name)")
            }
            #expect(script.contains("\"" + HTML.Site.Finder.mark + "\""))
        }

        @Test
        func `A fragment form carries the part's name, its target, its title and its failure under the kit's own names`() throws {
            let fragment = HTML.Site.Fragment(
                "results",
                target: "results",
                title: .init(field: "q", "Search: " + HTML.Site.Fragment.Title.slot, empty: "Search"),
                failure: "offline"
            )
            let form = try String(
                HTML.Site.Fragment.Form(action: "/search", fragment) {
                    HTML.Site.Field(name: "layer", value: "atoms")
                }
            )
            #expect(form.hasPrefix(#"<form method="get" action="/search" "#))
            #expect(form.contains(HTML.Site.Fragment.Hook.name + #"="results""#))
            #expect(form.contains(HTML.Site.Fragment.Hook.target + #"="results""#))
            #expect(form.contains(HTML.Site.Fragment.Hook.title + #"="Search: {}""#))
            #expect(form.contains(HTML.Site.Fragment.Hook.field + #"="q""#))
            #expect(form.contains(HTML.Site.Fragment.Hook.empty + #"="Search""#))
            #expect(form.contains(HTML.Site.Fragment.Hook.failure + #"="offline""#))
            #expect(form.contains(#"<input type="hidden" name="layer" value="atoms"></form>"#))
            #expect(form.hasSuffix("</form><script>" + HTML.Site.Fragment.Script.source.rawValue + "</script>"))

            let bare = try String(HTML.Site.Fragment.Form(action: "/search", .init("results", target: "list")) { HTML.Empty() })
            for name in [HTML.Site.Fragment.Hook.title, HTML.Site.Fragment.Hook.field, HTML.Site.Fragment.Hook.empty, HTML.Site.Fragment.Hook.failure] {
                #expect(!bare.contains(name + "="), "\(name)")
            }
        }

        @Test
        func `The fragment's script reads every hook, the header and the title's slot by the kit's own names`() {
            let script = HTML.Site.Fragment.Script.source.rawValue
            for name in [
                HTML.Site.Fragment.Hook.name, HTML.Site.Fragment.Hook.target, HTML.Site.Fragment.Hook.title,
                HTML.Site.Fragment.Hook.field, HTML.Site.Fragment.Hook.empty, HTML.Site.Fragment.Hook.failure,
                "form[" + HTML.Site.Fragment.Hook.name + "]", HTML.Site.Fragment.header, HTML.Site.Fragment.Title.slot,
            ] {
                #expect(script.contains("\"" + name + "\""), "\(name)")
            }
        }

        @Test
        func `A copy view draws a read-only input and a button that names it under the kit's own hooks, then the script`() throws {
            let copy = HTML.Site.Copy(id: "invite", text: "https://example.com/i/1?a=b&c=d", label: "Copy", done: "Copied", milliseconds: 1500)
            let view = try String(HTML.Site.Copy.View(copy))
            #expect(view.contains(#"id="invite""#))
            #expect(view.contains("readonly"))
            #expect(view.contains(#"value="https://example.com/i/1?a=b&amp;c=d""#))
            #expect(view.contains(HTML.Site.Copy.Hook.source + #"="invite""#))
            #expect(view.contains(HTML.Site.Copy.Hook.done + #"="Copied""#))
            #expect(view.contains(HTML.Site.Copy.Hook.milliseconds + #"="1500""#))
            #expect(!view.contains(HTML.Site.Copy.Hook.text + "="))
            #expect(view.hasSuffix("<script>" + HTML.Site.Copy.Script.source.rawValue + "</script>"))

            let bare = try String(HTML.Site.Copy.Button(.text("abc"), label: "Copy", done: "Copied"))
            #expect(bare.contains(HTML.Site.Copy.Hook.text + #"="abc""#))
            #expect(bare.contains(HTML.Site.Copy.Hook.milliseconds + #"="2000""#))
            #expect(!bare.contains(HTML.Site.Copy.Hook.source + "="))
        }

        @Test
        func `The copy script reads every hook by the kit's own names and selects the input when the clipboard is refused`() {
            let script = HTML.Site.Copy.Script.source.rawValue
            for name in [
                HTML.Site.Copy.Hook.text, HTML.Site.Copy.Hook.source, HTML.Site.Copy.Hook.done, HTML.Site.Copy.Hook.milliseconds,
                "button[" + HTML.Site.Copy.Hook.name + "]",
            ] {
                #expect(script.contains("\"" + name + "\""), "\(name)")
            }
            #expect(script.contains("navigator.clipboard.writeText"))
            #expect(script.contains("input.select()"))
        }

        @Test
        func `A menu draws an item with its drawing, a divider, and a submenu that folds open`() throws {
            let menu = try String(
                HTML.Site.Menu.Entry.item(.init(.init("Settings", to: "/settings"), glyph: HTML.Site.Glyph.sliders, hook: "data-closed"))
            )
            #expect(menu.hasPrefix(#"<a data-closed href="/settings"><svg"#))
            #expect(menu.hasSuffix("</svg>Settings</a>"))
            let help = try String(HTML.Site.Menu.Submenu("Help", links: [.init("Terms", to: "/terms")]))
            #expect(help.hasPrefix(#"<details class="site-help"><summary><svg"#))
            #expect(help.contains(#"<span>Help</span>"#))
            #expect(help.hasSuffix(#"<div class="site-sub"><a href="/terms">Terms</a></div></details>"#))
            #expect(try String(HTML.Site.Menu.Divider()) == "<hr>")
        }

        @Test
        func `A settings page has its head, and a section with its rows, its line and its way elsewhere`() throws {
            let page = try String(
                HTML.Site.Settings.Page(title: "Settings", address: "ada@example.com") {
                    HTML.Site.Settings.Section("Appearance") {
                        HTML.Site.Settings.Row("Theme") {
                            HTML.Site.Themes(name: "Appearance", system: "System", light: "Light", dark: "Dark")
                        }
                    }
                    HTML.Site.Settings.Section("Security", text: "Your sign-in.", action: .init("Manage", to: "https://id.example/account"))
                }
            )
            #expect(page.hasPrefix(#"<div class="site-settings"><div class="site-sethead"><h1>Settings</h1><p>ada@example.com</p></div>"#))
            #expect(page.contains(#"<section class="site-setting"><h2>Appearance</h2><div class="site-setrow"><span>Theme</span><span class="site-themes" role="group" aria-label="Appearance">"#))
            #expect(page.contains(#"data-theme-set="dark""#))
            #expect(page.contains(#"<section class="site-setting"><h2>Security</h2><p>Your sign-in.</p><a class="site-setgo" href="https://id.example/account">Manage</a></section>"#))
        }
    }
#endif
