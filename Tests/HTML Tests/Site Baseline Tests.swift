#if Site
    import Domain
    import HTML
    import HTML_CSS
    import HTML_Site
    import IETF_BCP_47
    import Testing
    import W3C_CSP
    import WHATWG_HTML

    enum `Site Baseline Tests` {}

    extension `Site Baseline Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
        }

        static func scripts(in page: String) -> [String] {
            page.split(separator: "<script", omittingEmptySubsequences: false).dropFirst().compactMap { part in
                guard let open = part.firstIndex(of: ">") else { return nil }
                let body = part[part.index(after: open)...]
                return body.split(separator: "</script>", maxSplits: 1, omittingEmptySubsequences: false).first.map(String.init)
            }
        }
    }

    extension `Site Baseline Tests`.Test.Unit {
        @Test
        func `The baseline holds the hash of every script that the site's views write`() throws {
            let theme = HTML.Theme(palette: HTML.Theme.plain.palette, key: "site-theme", domain: try Domain("example.org"))
            let site = HTML.Site(theme: theme, style: .inline("body{margin:0}"))
            let labels = HTML.Site.Finder.Labels(name: "Find", placeholder: "Find", close: "Close", move: "Move", open: "Open", shut: "Shut", unavailable: "Unavailable")
            let page = try String(
                HTML.Site.Document(site, title: "Page", language: try IETF.BCP.`47`.Tag("en")) {
                    HTML.Theme.Switching(theme)
                    HTML.Site.Frame.View(`Site Tests`.frame) {
                        HTML.Site.Finder.View(HTML.Site.Finder(action: "/find", source: "/find.json", labels: labels))
                        HTML.Site.Copy.View(HTML.Site.Copy(id: "invite", text: "abc", label: "Copy", done: "Copied", milliseconds: 1500))
                        HTML.Site.Fragment.Form(action: "/search", .init("results", target: "list")) { HTML.Empty() }
                        HTML.Site.Gallery([], address: { "?from=\($0)" })
                    }
                }
            )
            let scripts = `Site Baseline Tests`.scripts(in: page)
            let baseline = HTML.Site.Baseline(site)
            #expect(Set(scripts).count == baseline.scripts.count)
            for script in scripts {
                let text = try WHATWG.HTML.Script.Text(validating: script)
                #expect(baseline.sources.contains(HTML.Site.Baseline.source(text)), "\(script.prefix(40))")
            }
        }

        @Test
        func `A source is the SHA-256 hash of the script's text, and the directive appends the site's own sources`() throws {
            let source = HTML.Site.Baseline.source(WHATWG.HTML.Script.Element.marking)
            #expect(source.serialized == "'sha256-qOhFsq0QMV2REqNwk5hGH5bZE9SkX6gt6yeyKdYPv+U='")
            let baseline = HTML.Site.Baseline(HTML.Site(theme: .plain, style: .inline("")))
            let directive = baseline.script(appending: [.self]).serialized
            #expect(directive.hasPrefix("script-src " + source.serialized + " "))
            #expect(directive.hasSuffix(" 'self'"))
        }
    }
#endif
