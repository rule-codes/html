#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import IETF_BCP_47
    import Testing
    import Theme
    import Domain

    #if canImport(JavaScriptCore)
        import JavaScriptCore
    #endif

    enum `Theme Tests` {}

    extension `Theme Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }

        static let palette = HTML.Theme.Palette(
            page: .init(light: .hex("ffffff"), dark: .hex("000000")),
            surface: .init(light: .hex("f5f5f5"), dark: .hex("111111")),
            deep: .init(light: .hex("eeeeee"), dark: .hex("222222")),
            raised: .init(light: .hex("fafafa"), dark: .hex("1a1a1a")),
            ink: .init(light: .hex("111111"), dark: .hex("f5f5f5")),
            soft: .init(light: .hex("555555"), dark: .hex("aaaaaa")),
            faint: .init(light: .hex("999999"), dark: .hex("777777")),
            line: .init(light: .hex("dddddd"), dark: .hex("333333")),
            onInk: .init(light: .hex("ffffff"), dark: .hex("000000")),
            accent: .init(light: .hex("0055cc"), dark: .hex("66aaff")),
            focus: .init(light: .hex("0055cc"), dark: .hex("66aaff")),
            ok: .init(light: .hex("117722"), dark: .hex("77dd88")),
            warn: .init(light: .hex("aa6600"), dark: .hex("ffbb55")),
            danger: .init(light: .hex("bb2222"), dark: .hex("ff8877"))
        )
    }

    extension `Theme Tests`.Test.Unit {
        @Test
        func `The stylesheet declares light on the root and dark where the reader or the system asks`() {
            let theme = HTML.Theme(
                palette: `Theme Tests`.palette,
                tokens: .init(light: [W3C.CSS.Variable<W3C.CSS.Length>("gap")(.rem(1))], dark: [])
            )
            let text = W3C.CSS.Stylesheet(theme).description
            #expect(text.contains(":root {"))
            #expect(text.contains("--page: #ffffff"))
            #expect(text.contains("--on-ink: #ffffff"))
            #expect(text.contains("--gap: 1rem"))
            #expect(text.contains("color-scheme: light"))
            #expect(text.contains("@media (prefers-color-scheme: dark)"))
            #expect(text.contains(#":root:not([data-theme="light"])"#))
            #expect(text.contains(#":root[data-theme="dark"]"#))
            #expect(text.contains("--page: #000000"))
            #expect(text.contains("color-scheme: dark"))
        }

        @Test
        func `A theme without a key writes no script of its own`() throws {
            let theme = HTML.Theme(palette: `Theme Tests`.palette)
            #expect(HTML.Theme.Script.stored(theme) == nil)
            #expect(HTML.Theme.Script.switching(theme) == nil)
            let head = try String(HTML.Theme.Head(theme))
            #expect(head.contains(#"<meta name="color-scheme" content="light dark">"#))
            #expect(head.contains(##"<meta name="theme-color" media="(prefers-color-scheme: light)" content="#ffffff">"##))
            #expect(head.contains(##"<meta name="theme-color" media="(prefers-color-scheme: dark)" content="#000000">"##))
            #expect(head.contains(#"document.documentElement.classList.add("js")"#))
            #expect(!head.contains("localStorage"))
            #expect(try String(HTML.Theme.Switching(theme)).isEmpty)
        }

        @Test
        func `A theme with a key reads the stored choice before the page is drawn`() throws {
            let theme = HTML.Theme(palette: `Theme Tests`.palette, key: "site-theme")
            let stored = try #require(HTML.Theme.Script.stored(theme))
            #expect(stored.description.contains(#"localStorage.getItem("site-theme")"#))
            #expect(stored.description.contains("dataset.theme=t"))
            let switching = try #require(HTML.Theme.Script.switching(theme))
            #expect(switching.description.contains(#"k="site-theme""#))
            #expect(switching.description.contains("[data-theme-set]"))
            #expect(try String(HTML.Theme.Head(theme)).contains(#"localStorage.getItem("site-theme")"#))
        }

        @Test
        func `A choice is a button that names its scheme`() throws {
            let light = try String(HTML.Theme.Choice(.light, label: "Light", glyph: HTML.Text("L")))
            #expect(light == #"<button type="button" data-theme-set="light" aria-label="Light" title="Light">L</button>"#)
            let system = try String(HTML.Theme.Choice(nil, label: "System", glyph: HTML.Text("S")))
            #expect(system.contains(#"data-theme-set="system""#))
        }

        @Test
        func `A page of the site holds its head in order`() throws {
            let site = HTML.Site(
                theme: HTML.Theme(palette: `Theme Tests`.palette, key: "k"),
                style: .link("/style.css"),
                icon: .init("/icon.svg", type: "image/svg+xml"),
                touchIcon: "/touch.png",
                manifest: "/manifest.json"
            )
            let page = try String(
                HTML.Site.Document(site, title: "Page", description: "About", language: try IETF.BCP.`47`.Tag("en"), indexing: .noindex) {
                    HTML.Text("Hello")
                }
            )
            let order = [
                #"<html lang="en" dir="ltr">"#, #"charset="utf-8""#, #"name="viewport""#, #"content="noindex""#, "<title>Page</title>",
                #"name="description""#, "/icon.svg", "/touch.png", "/manifest.json", #"name="color-scheme""#,
                "localStorage", "/style.css", "Hello",
            ]
            var rest = page[...]
            for part in order {
                let found = try #require(rest.firstRange(of: part), "\(part) is missing or out of order")
                rest = rest[found.upperBound...]
            }
        }
    }

    extension `Theme Tests`.Test.`Edge Case` {
        @Test
        func `A key with line separators and control characters writes them as escapes`() throws {
            let theme = HTML.Theme(palette: `Theme Tests`.palette, key: "a\u{2028}b\u{2029}c\u{1}d\u{20AC}")
            let stored = try #require(HTML.Theme.Script.stored(theme))
            #expect(stored.description.contains(#"getItem("a\u2028b\u2029c\u0001d€")"#))
        }

        @Test
        func `A theme with a domain reads the cookie of that domain, and a theme without a key reads nothing`() throws {
            let theme = HTML.Theme(palette: `Theme Tests`.palette, key: "k", domain: try Domain("example.org"))
            #expect(try #require(HTML.Theme.Script.stored(theme)).description.contains(#"document.cookie.split("; ")"#))
            #expect(HTML.Theme.Script.stored(HTML.Theme(palette: `Theme Tests`.palette)) == nil)
        }

        @Test
        func `An icon without a type names only its address`() throws {
            let site = HTML.Site(theme: HTML.Theme(palette: `Theme Tests`.palette), style: .inline(""), icon: .init("/icon.png"))
            let page = try String(HTML.Site.Document(site, title: "T", language: try IETF.BCP.`47`.Tag("en")) { HTML.Text("x") })
            #expect(page.lowercased().hasPrefix("<!doctype html><html"))
            #expect(page.contains(#"<link rel="icon" href="/icon.png">"#) || page.contains(#"<link href="/icon.png" rel="icon">"#))
        }

        @Test
        func `A key cannot end the script or the string`() throws {
            let theme = HTML.Theme(palette: `Theme Tests`.palette, key: #"a"</script><b\"#)
            let stored = try #require(HTML.Theme.Script.stored(theme))
            #expect(!stored.description.contains("</script"))
            #expect(stored.description.contains(#"getItem("a\"\u003c/script>\u003cb\\")"#))
        }

        @Test
        func `An indexed page with an inline style has no noindex and holds its style`() throws {
            let site = HTML.Site(theme: HTML.Theme(palette: `Theme Tests`.palette), style: .inline("body{margin:0}"))
            let page = try String(HTML.Site.Document(site, title: "T", language: try IETF.BCP.`47`.Tag("nl")) { HTML.Text("x") })
            #expect(!page.contains("noindex"))
            #expect(page.contains("<style>body{margin:0}</style>"))
            #expect(!page.contains("localStorage"))
        }

        @Test
        func `A right-to-left language writes dir rtl`() throws {
            let site = HTML.Site(theme: HTML.Theme(palette: `Theme Tests`.palette), style: .inline("body{margin:0}"))
            let page = try String(HTML.Site.Document(site, title: "T", language: try IETF.BCP.`47`.Tag("ar")) { HTML.Text("x") })
            #expect(page.contains(#"<html lang="ar" dir="rtl">"#))
        }
    }
    #if canImport(JavaScriptCore)
        extension `Theme Tests`.Test.Unit {
            static func run(_ script: WHATWG.HTML.Script.Text, stored: String?, cookie: String, click: String? = nil) -> (theme: String, cookie: String)? {
                guard let context = JSContext() else { return nil }
                context.evaluateScript(
                    """
                    var store = { "site-theme": \(stored.map { "\"\($0)\"" } ?? "null") };
                    var localStorage = { getItem: (k) => store[k] === undefined ? null : store[k], setItem: (k, v) => { store[k] = v; } };
                    var jar = "\(cookie)", written = "", listeners = [];
                    var document = {
                        documentElement: { dataset: {} },
                        querySelectorAll: () => [],
                        addEventListener: (n, f) => listeners.push(f)
                    };
                    Object.defineProperty(document, "cookie", { get: () => jar, set: (v) => { written = v; } });
                    """
                )
                context.evaluateScript(script.description)
                if let click {
                    context.evaluateScript(#"listeners.forEach((f) => f({ target: { closest: () => ({ dataset: { themeSet: "\#(click)" } }) } }))"#)
                }
                let theme = context.evaluateScript("document.documentElement.dataset.theme || ''")?.toString() ?? ""
                let written = context.evaluateScript("written")?.toString() ?? ""
                return (theme, written)
            }

            @Test
            func `A theme with a domain reads the choice its sign-in host cannot store, and keeps each choice on the domain`() throws {
                let theme = HTML.Theme(palette: `Theme Tests`.palette, key: "site-theme", domain: try Domain("example.org"))
                let stored = try #require(HTML.Theme.Script.stored(theme))
                #expect(try #require(Self.run(stored, stored: nil, cookie: "a=1; site-theme=dark")).theme == "dark")
                #expect(try #require(Self.run(stored, stored: "light", cookie: "site-theme=dark")).theme == "light")
                #expect(try #require(Self.run(stored, stored: nil, cookie: "other-site-theme=dark")).theme.isEmpty)
                let switching = try #require(HTML.Theme.Script.switching(theme))
                let chosen = try #require(Self.run(switching, stored: nil, cookie: "", click: "light"))
                #expect(chosen.cookie.hasPrefix("site-theme=light;domain=example.org;path=/;"))
                #expect(try #require(Self.run(switching, stored: "dark", cookie: "")).cookie.hasPrefix("site-theme=dark;"))
                let alone = try #require(HTML.Theme.Script.switching(HTML.Theme(palette: `Theme Tests`.palette, key: "site-theme")))
                #expect(try #require(Self.run(alone, stored: nil, cookie: "", click: "dark")).cookie.isEmpty)
            }
        }
    #endif
#endif
