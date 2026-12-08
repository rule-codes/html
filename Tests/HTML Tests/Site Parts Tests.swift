#if CSS
    import HTML
    import HTML_CSS
    import IETF_RFC_5646
    import Testing

    enum `Site Parts Tests` {}

    extension `Site Parts Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
        }
    }

    extension `Site Parts Tests`.Test.Unit {
        @Test
        func `A hidden field carries its name and value`() throws {
            let field = try String(HTML.Site.Field(name: "return", value: "/home"))
            #expect(field.contains(#"type="hidden""#))
            #expect(field.contains(#"name="return""#))
            #expect(field.contains(#"value="/home""#))
        }

        @Test
        func `A policy shows its version, the other version and each entry`() throws {
            let policy = try String(
                HTML.Site.Legal(
                    "Terms",
                    kicker: "Legal",
                    version: "1 December 2026",
                    other: .init("Nederlands", to: "/nl/terms"),
                    entries: [.init("Use", text: "Use it well.")]
                )
            )
            #expect(policy.hasPrefix(#"<div class="site-legal"><p class="site-kicker">Legal</p><h1>Terms</h1>"#))
            #expect(policy.contains(#"<span>1 December 2026</span>"#))
            #expect(policy.contains(#"<a href="/nl/terms">Nederlands</a>"#))
            #expect(policy.contains("<section><h2>Use</h2><p>Use it well.</p></section>"))
        }

        @Test
        func `A message has its title, its text and one way on`() throws {
            let message = try String(HTML.Site.Message("Not found", text: "No page here.", link: .init("Home", to: "/")))
            #expect(message == #"<h1>Not found</h1><p class="site-lead">No page here.</p><p><a href="/">Home</a></p>"#)
        }

        @Test
        func `A notice that went well is a status, and a problem is an alert`() throws {
            let done = try String(HTML.Site.Notice("Saved.", kind: .done))
            let problem = try String(HTML.Site.Notice("Try again.", kind: .problem))
            #expect(done.contains(#"role="status""#))
            #expect(done.contains("site-done"))
            #expect(problem.contains(#"role="alert""#))
            #expect(problem.contains("site-problem"))
        }

        @Test
        func `The row of languages marks the one the reader is on`() throws {
            let row = try String(
                HTML.Site.Languages(
                    [.init("English", to: "/en", in: try IETF.RFC.`5646`.Tag("en")), .init("Nederlands", to: "/nl", in: try IETF.RFC.`5646`.Tag("nl"))],
                    current: try IETF.RFC.`5646`.Tag("nl")
                )
            )
            #expect(row.hasPrefix(#"<span class="site-languages">"#))
            #expect(row.contains(#"hreflang="nl""#))
            #expect(row.ranges(of: "aria-current").count == 1)
        }

        @Test
        func `An input with a problem says so, and points to its hint and its problem`() throws {
            let input = try String(
                HTML.Site.Input(
                    "Email",
                    name: "email",
                    kind: .email,
                    hint: "We send a code.",
                    problem: .init("That is not an address.", prefix: "Error:")
                )
            )
            #expect(input.contains("site-wrong"))
            #expect(input.contains(#"<label for="email">Email</label>"#))
            #expect(input.contains(#"aria-describedby="email-hint email-error""#))
            #expect(input.contains(#"aria-invalid="true""#))
            #expect(input.contains(#"type="email""#))
            #expect(input.contains(#"<span class="site-unseen">Error:</span>"#))
        }

        @Test
        func `A paragraph input is a text area with its limit`() throws {
            let input = try String(HTML.Site.Input("Note", name: "note", kind: .paragraph(limit: 500), requirement: .optional))
            #expect(input.contains("<textarea"))
            #expect(input.contains(#"maxlength="500""#))
            #expect(!input.contains("required"))
        }

        @Test
        func `A folded row opens to its content, and a shown row shows it`() throws {
            let listing = try String(
                HTML.Site.Listing {
                    HTML.Site.Row("First", facts: ["today"], opening: .folded(group: "rows")) { HTML.p { "Inside" } }
                    HTML.Site.Row("Second", id: "second") { HTML.p { "Plain" } }
                }
            )
            #expect(listing.hasPrefix(#"<ul class="site-listing">"#))
            #expect(listing.contains(#"<details name="rows"><summary>"#))
            #expect(listing.contains(#"<span class="site-heading">First</span>"#))
            #expect(listing.contains(#"<div class="site-opened"><p>Inside</p></div>"#))
            #expect(listing.contains(#"id="second""#))
        }

        @Test
        func `A chip shows its count only when there is one`() throws {
            let chips = try String(
                HTML.Site.Chips([.init("Open", to: "/open", count: 3), .init("Closed", to: "/closed", count: 0)], current: "/open")
            )
            #expect(chips.contains(#"<span class="site-count">3</span>"#))
            #expect(chips.ranges(of: "site-count").count == 1)
        }

        @Test
        func `The sheet holds the rules of the new parts`() {
            let sheet = HTML.Site.Sheet.text(.plain)
            #expect(sheet.contains(".site-unseen"))
            #expect(sheet.contains(".site-listing"))
            #expect(sheet.contains(".site-count"))
        }
    }
#endif
