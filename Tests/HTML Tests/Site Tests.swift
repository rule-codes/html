#if CSS
    import HTML
    import HTML_CSS
    import Testing

    enum `Site Tests` {}

    extension `Site Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }

        static let frame = HTML.Site.Frame(
            mark: .init("example", to: "/"),
            navigation: [.init("Packages", to: "/packages"), .init("Licence", to: "/licence")],
            person: .guest(entrance: .init("Sign in", to: "https://id.example/sign-in")),
            notice: "A notice.",
            footer: [.init("Terms", to: "/terms")]
        )
    }

    extension `Site Tests`.Test.Unit {
        @Test
        func `A frame draws the header, the content in its column and the footer`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame, current: "/licence") { HTML.p { "Content" } })
            #expect(page.contains(#"<header class="site-header">"#))
            #expect(page.contains(#"<a class="site-mark" href="/">example</a>"#))
            #expect(page.contains(#"<a href="/packages">Packages</a>"#))
            #expect(page.contains(#"<a aria-current="page" href="/licence">Licence</a>"#))
            #expect(page.contains(#"<a href="https://id.example/sign-in">Sign in</a>"#))
            #expect(page.contains(#"<main class="site-main"><p>Content</p></main>"#))
            #expect(page.contains(#"<footer class="site-footer"><p>A notice.</p><p><a href="/terms">Terms</a></p></footer>"#))
        }

        @Test
        func `A wide frame widens the header, the content and the footer`() throws {
            let page = try String(HTML.Site.Frame.View(`Site Tests`.frame, width: .wide) { HTML.Empty() })
            #expect(page.contains(#"class="site-header site-wide""#))
            #expect(page.contains(#"class="site-main site-wide""#))
            #expect(page.contains(#"class="site-footer site-wide""#))
        }

        @Test
        func `A member has a name, the way to the account and a form that leads out`() throws {
            var frame = `Site Tests`.frame
            frame.person = .member(
                .init(
                    name: "Ada",
                    account: .init("Account", to: "https://id.example/account"),
                    exit: .init("Sign out", action: "https://id.example/sign-out", fields: [.init(name: "return", value: "/")])
                )
            )
            let page = try String(HTML.Site.Frame.View(frame) { HTML.Empty() })
            #expect(page.contains("<span>Ada</span>"))
            #expect(page.contains(#"<a href="https://id.example/account">Account</a>"#))
            #expect(page.contains(#"action="https://id.example/sign-out""#))
            #expect(page.contains(#"name="return""#))
            #expect(page.contains(">Sign out</button>"))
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
        func `The sheet's text holds the theme, the frame and the parts, and names no color of its own`() {
            let text = HTML.Site.Sheet.text(HTML.Theme(palette: `Theme Tests`.palette))
            #expect(text.contains("--page:#ffffff"))
            #expect(text.contains(".site-header"))
            #expect(text.contains("max-width:46rem"))
            #expect(text.contains(".site-wide"))
            #expect(text.contains("max-width:72rem"))
            #expect(text.contains("content:attr(data-head)"))
            #expect(text.contains("@media (max-width: 640px)"))
            let rules = [HTML.Site.Sheet.base, HTML.Site.Sheet.frame, HTML.Site.Sheet.parts].map(\.description).joined()
            #expect(!rules.contains("#"))
            #expect(!rules.contains("rgb"))
        }
    }

    extension `Site Tests`.Test.Unit {
        @Test
        func `A setting of its own has the plain theme, the site's sheet and a frame with only the mark`() {
            let setting = HTML.Site.Setting(mark: .init("census", to: "/"))
            #expect(setting.site.theme == .plain)
            #expect(setting.site.style == .inline(HTML.Site.Sheet.text(.plain)))
            #expect(setting.frame == HTML.Site.Frame(mark: .init("census", to: "/")))
        }
    }

    extension `Site Tests`.Test.`Edge Case` {
        @Test
        func `A frame without a person, a notice or footer links draws none`() throws {
            let page = try String(HTML.Site.Frame.View(HTML.Site.Frame(mark: .init("example", to: "/"))) { HTML.Empty() })
            #expect(!page.contains("site-person"))
            #expect(page.contains(#"<footer class="site-footer"></footer>"#))
        }
    }
#endif
