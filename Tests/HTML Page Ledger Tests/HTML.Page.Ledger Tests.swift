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

        @Test func `a ledger without an entry's budget is refused`() {
            #expect(throws: DecodingError.self) { try HTML.Page.Ledger(toml: "[page.\"/\"]\nease = 60\n") }
        }
    }
#endif
