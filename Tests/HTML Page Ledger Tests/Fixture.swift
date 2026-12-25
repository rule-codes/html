#if Ledger
    import Cardinal
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Time

    enum Fixture {
        static let now = Time.Instant(secondsSinceUnixEpoch: 1_793_750_400)

        static let pairs = [HTML.Page.Ledger.Style.Pair("ink", on: "bg"), HTML.Page.Ledger.Style.Pair("bg", on: "accent")]

        static let style = ":root { --ink: #111111; --bg: #ffffff; --accent: #005fcc }"

        static let security = """
            Contact: mailto:security@example.com
            Expires: 2027-10-01T00:00:00Z
            Policy: https://example.com/security/

            """

        static let page = """
            <!doctype html>
            <html lang="en">
            <head><title>Lantern</title></head>
            <body>
            <header><a href="/">Example Shop</a></header>
            <main>
            <h1>Lantern</h1>
            <p>A lamp for the night.</p>
            <p>It costs €19 <em>once</em>, and works on macOS 27.</p>
            </main>
            <footer>1 Example Street</footer>
            </body>
            </html>
            """

        static let ledger = HTML.Page.Ledger(
            pages: ["/": HTML.Page.Ledger.Entry(words: 40, ease: 60)],
            duties: [HTML.Page.Ledger.Duty(id: "seller", law: "question: who sells it", scope: .every, says: ["1 Example Street"])]
        )

        static func site(
            _ pages: [HTML.Page.Ledger.Path: String] = ["/": page],
            files: [HTML.Page.Ledger.Path: String] = [:],
            served: Set<HTML.Page.Ledger.Path> = []
        ) -> HTML.Page.Ledger.Site {
            let common: [HTML.Page.Ledger.Path: String] = ["/style.css": style, "/.well-known/security.txt": security]
            return HTML.Page.Ledger.Site(
                pages: pages.mapValues { HTML.Page($0) },
                files: common.merging(files) { _, last in last }.mapValues { [UInt8]($0.utf8) },
                served: served,
                pairs: pairs
            )
        }

        static func problems(_ site: HTML.Page.Ledger.Site, _ ledgers: [HTML.Page.Ledger] = [ledger]) -> [HTML.Page.Ledger.Problem] {
            HTML.Page.Ledger.Report(site, against: ledgers, at: now).problems
        }

        static func body(_ main: String, language: String = "en") -> String {
            "<!doctype html><html lang=\"\(language)\"><body><main><h1>Lantern</h1>\(main)</main>"
                + "<footer>1 Example Street</footer></body></html>"
        }
    }
#endif
