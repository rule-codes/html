#if Site
    import Highlighting
    import HTML
    import HTML_CSS
    import HTML_Site
    import IETF_BCP_47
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
                    versionLine: "1 December 2026",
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
        func `A card of a gallery links its title and shows its code, its facts and its text`() throws {
            let gallery = try String(HTML.Site.Gallery([.init("sql", to: "/packages/sql", facts: ["a & b"], text: "Typed.", picture: .code(.init("select 1")))], address: { "?from=\($0)" }))
            #expect(gallery.contains(#"<a class="site-tile" href="/packages/sql">"#))
            #expect(gallery.contains("<strong>sql</strong>"))
            #expect(gallery.contains("select 1"))
            #expect(gallery.contains("a &amp; b"))
            #expect(gallery.contains("Typed."))
        }

        @Test
        func `A card with highlighted code draws each token`() throws {
            let code = HTML.Site.Code("a\nb", lines: [[.init(text: "a", role: .plain)], [.init(text: "b", role: .plain)]])
            let card = try String(HTML.Site.Gallery.Card("sql", to: "/sql", picture: .code(code)))
            #expect(card.contains("<code>a\nb</code>"))
        }

        @Test
        func `A day names itself above its entries`() throws {
            let day = try String(HTML.Site.Day("Wed 9 Dec") { HTML.p { "Post" } })
            #expect(day == #"<section class="site-day"><h3 class="site-dayname">Wed 9 Dec</h3><p>Post</p></section>"#)
        }

        @Test
        func `A badge shows its channel and status, and links when it has an address`() throws {
            let plain = try String(HTML.Site.Badge("Mastodon", said: "Waiting", status: .waiting))
            let linked = try String(HTML.Site.Badge("Mastodon", said: "Posted", status: .posted, address: "#delivery-3"))
            #expect(plain.hasPrefix(#"<span class="site-badge site-is-waiting"><span>"#))
            #expect(!plain.contains("<a "))
            #expect(plain.contains(#"<span class="site-channel">Mastodon</span>"#))
            #expect(plain.contains(#"<span class="site-state">Waiting</span>"#))
            #expect(linked.contains(##"<a href="#delivery-3">"##))
            #expect(linked.contains("site-is-posted"))
        }

        @Test
        func `A label alone draws the dot, the name and the state`() throws {
            let label = try String(HTML.Site.Badge.Label("Mastodon", said: "Waiting"))
            #expect(label == ##"<span><span class="site-dot" aria-hidden="true"></span><span class="site-channel">Mastodon</span><span class="site-state">Waiting</span></span>"##)
        }

        @Test
        func `Every status has its own class`() {
            #expect(Set(HTML.Site.Badge.Status.allCases.map(\.class)).count == HTML.Site.Badge.Status.allCases.count)
        }

        @Test
        func `An approval puts its control between the word that it is decided and its deadline`() throws {
            let waiting = try String(HTML.Site.Approval(deadline: "Before 19:00") { HTML.button { "Approve all" } })
            let decided = try String(HTML.Site.Approval(ready: "All approved") { HTML.button { "Withdraw" } })
            #expect(waiting == #"<div class="site-approval"><button>Approve all</button><span class="site-deadline">Before 19:00</span></div>"#)
            #expect(decided == #"<div class="site-approval"><span class="site-ready">All approved</span><button>Withdraw</button></div>"#)
        }

        @Test
        func `The sheet draws the day, the badge and the approval`() {
            let text = HTML.Site.Sheet.text(.plain)
            for name in ["site-day", "site-dayname", "site-badge", "site-is-failed", "site-approval", "site-deadline"] {
                #expect(text.contains(".\(name)"))
            }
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
                    [.init("English", to: "/en", in: try IETF.BCP.`47`.Tag("en")), .init("Nederlands", to: "/nl", in: try IETF.BCP.`47`.Tag("nl"))],
                    current: try IETF.BCP.`47`.Tag("nl")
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
        func `A select sends the chosen option's value under its name`() throws {
            let select = try String(
                HTML.Site.Select("Status", name: "status", options: [.init("Found", value: "found"), .init("Listed", value: "listed")], chosen: "listed")
            )
            #expect(select.contains(#"<label for="status">Status</label>"#))
            #expect(select.contains(#"<select class="site-entry" id="status" name="status">"#))
            #expect(select.contains(#"<option value="found">Found</option>"#))
            #expect(select.contains(#"<option value="listed" selected="selected">Listed</option>"#))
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
        func `A linked table makes the chosen cell of a row a link`() throws {
            let table = try String(
                HTML.Site.Linked(
                    ["Name", "Count"],
                    numbers: [1],
                    rows: [.init(["html", "3"], to: "/html"), .init(["css", "5"])]
                )
            )
            #expect(table.contains(#"<td data-head="Name"><a href="/html">html</a></td>"#))
            #expect(table.contains(#"<td data-head="Name">css</td>"#))
            #expect(table.contains(#"<td class="site-number" data-head="Count">3</td>"#))
        }

        @Test
        func `A bar of choices links each way but the chosen one, with a dot between`() throws {
            let bar = try String(
                HTML.Site.Choices(
                    "Order:",
                    options: [.init("Name", to: "/?o=name", chosen: true), .init("Size", to: "/?o=size"), .init("Age", to: "/?o=age")]
                )
            )
            #expect(bar.contains("<strong>Name</strong>"))
            #expect(bar.contains(#"<a href="/?o=size">Size</a>"#))
            #expect(bar.contains(" · "))
            #expect(bar.ranges(of: " · ").count == 2)
            #expect(bar.contains("site-soft"))
        }

        @Test
        func `Steps are a numbered list in the order given`() throws {
            let steps = try String(HTML.Site.Steps([.init("Open", text: "the file."), .init("Save", text: "it.")]))
            #expect(steps.hasPrefix("<ol><li><strong>Open</strong> the file.</li>"))
            #expect(steps.hasSuffix("<li><strong>Save</strong> it.</li></ol>"))
        }

        @Test
        func `The sheet holds the rules of the new parts`() {
            let sheet = HTML.Site.Sheet.text(.plain)
            #expect(sheet.contains(".site-unseen"))
            #expect(sheet.contains(".site-listing"))
            #expect(sheet.contains(".site-count"))
        }

        @Test(arguments: [
            (HTML.Site.Input.Kind.text, #"class="site-entry" id="n" name="n" type="text" value="v""#),
            (.name, #"class="site-entry" id="n" name="n" type="text" value="v" autocomplete="off" maxlength="60""#),
            (.email, #"class="site-entry" id="n" name="n" type="email" value="v" autocomplete="username webauthn" inputmode="email" autocapitalize="none" spellcheck="false""#),
            (.code, #"class="site-entry site-digits" id="n" name="n" type="text" value="v" autocomplete="one-time-code" inputmode="numeric" autocapitalize="none" spellcheck="false""#),
            (.recovery, #"class="site-entry site-typed" id="n" name="n" type="text" value="v" autocomplete="off" autocapitalize="none" spellcheck="false""#),
            (.day, #"class="site-entry" id="n" name="n" type="date" value="v""#),
            (.handle, #"class="site-entry" id="n" name="n" type="text" value="v" autocomplete="off" autocapitalize="none" spellcheck="false""#),
            (.secret, #"class="site-entry" id="n" name="n" type="password" value="v" autocomplete="off" autocapitalize="none" spellcheck="false""#),
        ])
        func `An input of each kind asks the browser for its own keyboard, help and limit`(kind: HTML.Site.Input.Kind, attributes: String) throws {
            let input = try String(HTML.Site.Input("Label", name: "n", value: "v", kind: kind, requirement: .optional))
            #expect(input == #"<div class="site-input"><label for="n">Label</label><input "# + attributes + "></div>")
        }

        @Test
        func `An input that takes the focus and one with a problem both ask for it`() throws {
            let focused = try String(HTML.Site.Input("Label", name: "n", kind: .text, focus: .taken))
            #expect(focused.contains(#"required="required""#))
            #expect(focused.contains(#"autofocus="autofocus""#))
            #expect(!focused.contains("aria-invalid"))
            let area = try String(HTML.Site.Input("Label", name: "n", kind: .paragraph(limit: 9), problem: .init("Too long.", prefix: "Error:")))
            #expect(area.contains(#"required="required""#))
            #expect(area.contains(#"aria-invalid="true""#))
            #expect(area.contains(#"autofocus="autofocus""#))
            let calm = try String(HTML.Site.Input("Label", name: "n", kind: .paragraph(limit: 9)))
            #expect(!calm.contains("autofocus"))
            #expect(!calm.contains("aria-invalid"))
        }

        @Test
        func `Each kind of word in a listing takes its own class`() throws {
            let roles: [(Highlighting.Role, String)] = [
                (.keyword, "keyword"), (.string, "string"), (.number, "number"), (.comment, "comment"),
                (.declarationType, "declaration"), (.declarationOther, "declaration"), (.projectType, "type"), (.systemType, "type"),
                (.projectMember, "member"), (.projectLabel, "member"), (.systemMember, "member"),
            ]
            for (role, name) in roles {
                let code = try String(HTML.Site.Code("a", lines: [[.init(text: "a", role: role)]]))
                #expect(code.contains(#"<span class="site-syntax-\#(name)">a</span>"#))
            }
        }

        @Test
        func `A menu holds links, a line between them and menus of their own`() throws {
            #expect(try String(HTML.Site.Menu.Entry.divider) == "<hr>")
            #expect(try String(HTML.Site.Menu.Entry.item(.init(.init("Home", to: "/")))) == #"<a href="/">Home</a>"#)
            let submenu = try String(HTML.Site.Menu.Entry.submenu(.init("Help", links: [.init("Guide", to: "/guide")])))
            #expect(submenu.hasPrefix(#"<details class="site-help"><summary>"#))
            #expect(submenu.hasSuffix(#"</summary><div class="site-sub"><a href="/guide">Guide</a></div></details>"#))
        }

        @Test
        func `A section of a legal text shows its link below its text`() throws {
            let section = try String(HTML.Site.Entry("Data", text: "An agreement applies.", link: .init("The agreement", to: "/agreement")))
            #expect(section == #"<section><h2>Data</h2><p>An agreement applies.</p><p><a href="/agreement">The agreement</a></p></section>"#)
        }

        @Test
        func `Languages with a hook carry it on every way`() throws {
            let row = try String(HTML.Site.Languages([.init("English", to: "/en", in: try IETF.BCP.`47`.Tag("en"))], hook: "data-language"))
            #expect(row == #"<span class="site-languages"><a hreflang="en" data-language href="/en">English</a></span>"#)
        }

        @Test
        func `A linked row with more cells than heads leaves the rest without a label`() throws {
            let table = try String(HTML.Site.Linked(["Name"], rows: [.init(["a", "b"], to: "/a")]))
            #expect(table.contains(#"<a href="/a">a</a>"#))
            #expect(!table.contains(#"<a href="/a">b</a>"#))
        }
    }
#endif
