#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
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
                menu: [.init("Terms", to: "/terms")],
                labels: labels
            ),
            notice: "A notice.",
            footer: [.init("Terms", to: "/terms")]
        )
    }

    extension `Site Tests`.Test.Unit {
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
        func `A member has a name, the way to the account and a form that leads out`() throws {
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
            #expect(page.contains(#"<a href="https://id.example/account">Account</a>"#))
            #expect(page.contains(#"action="https://id.example/sign-out""#))
            #expect(page.contains(#"name="return""#))
            #expect(page.contains("Sign out</button>"))
            #expect(HTML.Site.Bar(frame.sidebar).trailing == .init("Account", to: "https://id.example/account"))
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
            #expect(code == #"<pre class="site-code"><code>let a = b &lt; c</code></pre>"#)
        }

        @Test
        func `A sidebar with a logo, a search and a theme chooser draws each, and a row shows its keys`() throws {
            var sidebar = HTML.Site.Sidebar(
                mark: .init("example", to: "/"),
                logo: HTML.Site.Glyph.screen,
                search: .init("Search", to: "/find"),
                rows: [.init(.init("New", to: "/new"), glyph: HTML.Site.Glyph.sun, keys: "N", hook: "data-new", on: true)],
                person: .guest(entrance: .init("Sign in", to: "/sign-in")),
                themes: .init(name: "Appearance", system: "System", light: "Light", dark: "Dark"),
                labels: .init(name: "Menu", toggle: "Hide", close: "Close", account: "You", guest: "Guest", absent: "Not signed in")
            )
            let page = try String(HTML.Site.Sidebar.View(sidebar))
            #expect(page.contains(#"<span class="site-logo">"#))
            #expect(page.contains(#"<span class="site-word">example</span>"#))
            #expect(page.contains(#"data-site-search"#))
            #expect(page.contains(#"<a class="site-row site-trail" href="/find">"#))
            #expect(page.contains(#"<a class="site-row site-on" aria-current="page" data-new href="/new">"#))
            #expect(page.contains("<kbd>N</kbd>"))
            #expect(page.contains(#"<span class="site-themes" role="group" aria-label="Appearance">"#))
            #expect(page.contains(#"data-theme-set="dark""#))
            #expect(page.contains(#"<span class="site-tip" aria-hidden="true">Hide<kbd>⇧⌘S</kbd></span>"#))
            sidebar.search = nil
            sidebar.themes = nil
            let plain = try String(HTML.Site.Sidebar.View(sidebar))
            #expect(!plain.contains("data-site-search"))
            #expect(!plain.contains("site-themes"))
        }

        @Test
        func `The frame's style holds the theme, the parts and the frame, and names no color but the black of a shadow`() {
            let text = HTML.Site.Frame.Sheet.text(HTML.Theme(palette: `Theme Tests`.palette))
            #expect(text.contains("--page:#ffffff"))
            #expect(text.contains(".site-side"))
            #expect(text.contains("max-width:46rem"))
            #expect(text.contains(".site-wide"))
            #expect(text.contains("max-width:72rem"))
            #expect(text.contains("content:attr(data-head)"))
            #expect(text.contains("@media (max-width: 640px)"))
            #expect(text.contains("@media (max-width: 760px)"))
            #expect(text.contains("@media (min-width: 761px)"))
            let rules = [HTML.Site.Sheet.base, HTML.Site.Sheet.parts, HTML.Site.Frame.Sheet.shell, HTML.Site.Frame.Sheet.railed, HTML.Site.Frame.Sheet.drawn]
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
#endif
