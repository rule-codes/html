#if Ledger
    import Cardinal
    import IETF_RFC_5646
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger.Report Tests` {
        @Test func `a page that keeps every rule has no problems, and the report prints its measures`() {
            let report = HTML.Page.Ledger.Report(Fixture.site(), against: [Fixture.ledger], at: Fixture.now)
            #expect(report.description == "/: 15 words (budget 40), reading ease 106 (floor 60)")
        }

        @Test func `a page no ledger names, and a page that is not built`() {
            let ledger = HTML.Page.Ledger(pages: ["/privacy/": HTML.Page.Ledger.Entry(words: 1, ease: 0)])
            #expect(
                Fixture.problems(Fixture.site(), [ledger]) == [.page("/", .unlisted), .page("/privacy/", .unbuilt)]
            )
        }

        @Test func `the error page, a skipped folder and a released page are not checked`() {
            var ledger = Fixture.ledger
            ledger.skipped = ["/beta/"]
            ledger.released = ["/credits/"]
            let pages: [HTML.Page.Ledger.Path: String] = [
                "/": Fixture.page, "/404.html": "", "/beta/index.html": "", "/beta/more/": "", "/credits/": "",
            ]
            #expect(Fixture.problems(Fixture.site(pages), [ledger]).isEmpty)
        }

        @Test func `the printed report lists the measures and then each problem`() {
            let ledger = HTML.Page.Ledger(pages: ["/": HTML.Page.Ledger.Entry(words: 14, ease: 0)])
            let report = HTML.Page.Ledger.Report(Fixture.site(), against: [ledger], at: Fixture.now)
            #expect(
                report.description
                    == "/: 15 words (budget 14), reading ease 106 (floor 0)\nFAIL /: 15 words, over its budget of 14"
            )
        }

        @Test func `the pages of a ledger are measured in the order of their paths`() {
            let entry = HTML.Page.Ledger.Entry(words: 40, ease: 0)
            let ledger = HTML.Page.Ledger(pages: ["/b/": entry, "/a/": entry])
            let site = Fixture.site(["/a/": Fixture.page, "/b/": Fixture.page])
            let report = HTML.Page.Ledger.Report(site, against: [ledger], at: Fixture.now)
            #expect(report.measures.map(\.path) == ["/a/", "/b/"])
        }

        @Test func `markup inside a preformatted block fails`() {
            let html = Fixture.body("<pre><b>bold</b></pre>")
            let problems = Fixture.problems(Fixture.site(["/": html])).map(\.description)
            #expect(problems.count == 1)
            #expect(problems.first?.hasPrefix("/: markup inside <pre>, write it escaped: ") == true)
        }

        @Test func `a style whose comment never ends is read up to the comment`() {
            let style = Fixture.style + " /* :root { --ink: #ffffff }"
            #expect(Fixture.problems(Fixture.site(files: ["/style.css": style])).isEmpty)
        }

        @Test func `a page over its budget and under its floor`() {
            let ledger = HTML.Page.Ledger(pages: ["/": HTML.Page.Ledger.Entry(words: 14, ease: 120)])
            let problems = Fixture.problems(Fixture.site(), [ledger]).map(\.description)
            #expect(
                problems == ["/: 15 words, over its budget of 14", "/: reading ease 106, under its floor of 120"]
            )
        }

        @Test func `a duty's words are asked of its page, and a duty on every page of its ledger's folder`() {
            let lantern = HTML.Page.Ledger(
                folder: "/lantern/",
                pages: ["/lantern/": HTML.Page.Ledger.Entry(words: 40, ease: 0)],
                duties: [
                    HTML.Page.Ledger.Duty(id: "terms", law: "Art. 1", scope: .every, says: ["Terms"]),
                    HTML.Page.Ledger.Duty(id: "price", law: "Art. 2", scope: .page("/lantern/"), says: ["€19 once, and", "€20"]),
                ]
            )
            let site = Fixture.site(["/": Fixture.page, "/lantern/": Fixture.page])
            #expect(
                Fixture.problems(site, [Fixture.ledger, lantern]) == [
                    .page("/lantern/", .unsaid("Terms", duty: "terms", law: "Art. 1")),
                    .page("/lantern/", .unsaid("€20", duty: "price", law: "Art. 2")),
                ]
            )
        }

        @Test func `a duty takes its words from the claims and the requirements, and an unknown claim fails`() {
            var ledger = Fixture.ledger
            ledger.claims = ["night": "A lamp for the night"]
            ledger.requirements = "works on macOS 27"
            ledger.duties = [
                HTML.Page.Ledger.Duty(id: "use", law: "question", scope: .page("/"), says: ["{claim:night}", "{requirements}", "{claim:day}"])
            ]
            #expect(Fixture.problems(Fixture.site(), [ledger]) == [.page("/", .unknown(.claim("day"), duty: "use"))])
            ledger.requirements = "works on macOS 28"
            #expect(
                Fixture.problems(Fixture.site(), [ledger]).first
                    == .page("/", .unsaid("works on macOS 28", duty: "use", law: "question"))
            )
        }

        @Test func `on a page of facts each block needs a claim, a duty or a plain word`() {
            var ledger = Fixture.ledger
            ledger.pages = ["/": HTML.Page.Ledger.Entry(words: 40, ease: 0, evidence: .asked(except: ["Lantern"]))]
            ledger.claims = ["night": "A lamp for the night"]
            let unbacked = HTML.Page.Ledger.Problem.page("/", .unbacked("It costs €19 once, and works on macOS 27."))
            #expect(Fixture.problems(Fixture.site(), [ledger]) == [unbacked])
            ledger.duties.append(HTML.Page.Ledger.Duty(id: "price", law: "Art. 2", scope: .page("/"), says: ["€19 once"]))
            #expect(Fixture.problems(Fixture.site(), [ledger]).isEmpty)
        }

        @Test func `a script, another language, a second title and a skipped heading level`() {
            let html = Fixture.body("<h3>Small</h3><h1>Again</h1><script>1</script>", language: "nl")
            #expect(
                Fixture.problems(Fixture.site(["/": html])) == [
                    .page("/", .script), .page("/", .language(.nl)), .page("/", .titles(2)),
                    .page("/", .heading(3, after: 1)),
                ]
            )
        }

        @Test func `a script in the head is a script`() {
            let html = Fixture.page.replacing("<title>", with: "<script src=/a.js></script><title>")
            #expect(Fixture.problems(Fixture.site(["/": html])) == [.page("/", .script)])
        }

        @Test func `a link leads to a page, a file, a released page or a served address`() {
            let html = Fixture.body(
                """
                <p><a href="/">a</a> <a href="/#top">b</a> <a href="/icon.png">c</a> <a href="/credits">d</a>
                <a href="/shop/thanks?a=1">e</a> <a href="/feed">f</a> <a href="https://example.com/none">g</a>
                <a href="#here">h</a> <a href="/none/">i</a> <a href="/feed/more">j</a></p>
                """
            )
            var ledger = Fixture.ledger
            ledger.released = ["/credits/"]
            let site = Fixture.site(["/": html], files: ["/icon.png": ""], served: ["/shop/", "/feed"])
            #expect(Fixture.problems(site, [ledger]) == [.page("/", .link("/none/")), .page("/", .link("/feed/more"))])
        }

        @Test func `a duty's words are found whatever inline tags and curly quotes stand in the page`() {
            var ledger = Fixture.ledger
            ledger.duties = [HTML.Page.Ledger.Duty(id: "so", law: "Art. 1", scope: .page("/"), says: ["It's so, \"here\"."])]
            let html = Fixture.body("<p>It’s <b>so</b>, “<i>here</i>”.</p>")
            #expect(Fixture.problems(Fixture.site(["/": html]), [ledger]).isEmpty)
        }

        @Test func `an anchor that is never closed is followed`() {
            let html = Fixture.body("<p><a href=\"/none/\">x</p>")
            #expect(Fixture.problems(Fixture.site(["/": html])) == [.page("/", .link("/none/"))])
        }
    }
#endif
