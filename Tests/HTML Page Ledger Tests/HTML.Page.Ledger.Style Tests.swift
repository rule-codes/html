#if Ledger
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import IEC
    import IEC_61966
    import IEC_61966_2_1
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

        @Test func `a contrast is written with two decimals`() {
            let white = IEC.`61966`.`2`.`1`.SRGB(gray: 1)
            #expect(HTML.Page.Ledger.Style.Contrast(white, white).description == "1.00")
            #expect(HTML.Page.Ledger.Style.Contrast(white, .init(gray: 0)).description == "21.00")
            #expect(HTML.Page.Ledger.Style.Contrast(white, .init(r: 1, g: 1, b: 0)).description == "1.07")
        }

        @Test func `a rule after one that closed stands on its own`() {
            let still = "@media (prefers-reduced-motion: no-preference) { a { color: red } }"
            #expect(
                problems(still + " a { animation: b 1s }") == [
                    "style: animation outside @media (prefers-reduced-motion: no-preference)"
                ]
            )
            #expect(problems("a { b { color: red } --x: 1; transition: c 1s }").count == 1)
        }

        @Test func `a comment that never ends hides nothing before it, and a color is read where it is one`() {
            #expect(problems(":root { --ink: #777777; --bg: #ffffff; --size: 1rem } /*") == ["style: light ink on bg contrasts 4.48, under 4.5"])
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
