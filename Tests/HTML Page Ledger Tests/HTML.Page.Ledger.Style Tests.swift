#if Ledger
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger.Style Tests` {
        private func problems(_ css: String) -> [String] {
            Fixture.problems(Fixture.site(files: ["/style.css": css])).map(\.description)
        }

        @Test func `contrast is checked in both schemes, from 4_5 up`() {
            let css = """
                /* :root { --ink: #ffffff; --bg: #ffffff } */
                :root { --ink: #767676; --bg: #ffffff; }
                @media (prefers-color-scheme: dark) { :root { --ink: #777777; --bg: #FFFFFF } }
                """
            #expect(problems(css) == ["style: dark ink on bg contrasts 4.48, under 4.5"])
        }

        @Test func `motion passes only where no reduced motion is asked`() {
            let still = "@media (prefers-reduced-motion: no-preference) { a { transition: color 1s } html { scroll-behavior: smooth } }"
            #expect(problems(still + " @keyframes a { from { color: red } } a { --transition: 1s }").isEmpty)
            #expect(
                problems("a:hover { transition-duration: 1s; animation: a 1s } @view-transition { navigation: auto }") == [
                    "style: animation outside @media (prefers-reduced-motion: no-preference)",
                    "style: transition outside @media (prefers-reduced-motion: no-preference)",
                    "style: view-transition outside @media (prefers-reduced-motion: no-preference)",
                ]
            )
        }

        @Test func `a site without its style sheet fails`() {
            var site = Fixture.site()
            site.files["/style.css"] = nil
            #expect(Fixture.problems(site) == [.style(.missing("/style.css"))])
        }
    }
#endif
