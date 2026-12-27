#if Ledger
    import Cardinal
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger Tests` {
        @Test func `a ledger and its claims are read from TOML`() throws {
            let ledger = try HTML.Page.Ledger(
                toml: """
                    released = ["/lantern/credits/"]

                    [skip]
                    beta = "closed"

                    [page."/lantern/"]
                    words = 132
                    ease = 60
                    facts = true
                    plain = ["Lantern"]

                    [page."/lantern/terms/"]
                    words = 225
                    ease = 60

                    [[duty]]
                    id = "documents"
                    law = "Art. 1"
                    page = "*"
                    says = ["Terms"]

                    [[duty]]
                    id = "use"
                    law = "question"
                    page = "/lantern/"
                    says = ["{claim:night}", "{requirements}"]
                    """,
                claims: "[[claim]]\nid = \"night\"\nsays = \"A lamp\"\ntest = \"night\"\n",
                requirements: "Needs macOS 27",
                folder: "/lantern"
            )
            #expect(
                ledger
                    == HTML.Page.Ledger(
                        folder: "/lantern/",
                        pages: [
                            "/lantern/": HTML.Page.Ledger.Entry(words: 132, ease: 60, evidence: .asked(except: ["Lantern"])),
                            "/lantern/terms/": HTML.Page.Ledger.Entry(words: 225, ease: 60),
                        ],
                        duties: [
                            HTML.Page.Ledger.Duty(id: "documents", law: "Art. 1", scope: .every, says: [.words("Terms")]),
                            HTML.Page.Ledger.Duty(
                                id: "use",
                                law: "question",
                                scope: .page("/lantern/"),
                                says: [.claim("night"), .requirements]
                            ),
                        ],
                        released: ["/lantern/credits/"],
                        skipped: ["/beta/"],
                        claims: ["night": "A lamp"],
                        requirements: "Needs macOS 27"
                    )
            )
        }

        @Test func `of two names for one page the first in order counts, and of two claims with one id the last`() throws {
            let ledger = try HTML.Page.Ledger(
                toml: """
                    [page."/lantern/index.html"]
                    words = 2
                    ease = 60

                    [page."/lantern/"]
                    words = 1
                    ease = 60
                    """,
                claims: "[[claim]]\nid = \"night\"\nsays = \"A lamp\"\n[[claim]]\nid = \"night\"\nsays = \"A light\"\n"
            )
            #expect(ledger.pages == ["/lantern/": HTML.Page.Ledger.Entry(words: 1, ease: 60)])
            #expect(ledger.claims == ["night": "A light"])
        }

        @Test func `what a ledger leaves out is empty`() throws {
            #expect(try HTML.Page.Ledger(toml: "") == HTML.Page.Ledger(pages: [:]))
            let asked = try HTML.Page.Ledger(toml: "[page.\"/\"]\nwords = 1\nease = 60\nfacts = true\n")
            #expect(asked.pages["/"]?.evidence == .asked(except: []))
        }

        @Test func `a wording is written as a ledger writes it`() {
            let wordings: [HTML.Page.Ledger.Wording] = ["Terms", "{claim:night}", "{requirements}"]
            #expect(wordings.map(\.description) == ["Terms", "{claim:night}", "{requirements}"])
        }

        @Test func `a ledger without an entry's budget is refused`() {
            #expect(throws: DecodingError.self) { try HTML.Page.Ledger(toml: "[page.\"/\"]\nease = 60\n") }
        }
    }
#endif
