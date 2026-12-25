#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import HTML
    import HTML_CSS
    import HTML_Site
    import HTML_SVG
    import IETF_BCP_47
    import SVG
    import Testing
    import Theme

    extension Allocations {
        static let byHandLink = HTML.Site.Link("Terms", to: "/terms")
        static let byHandLabels = HTML.Site.Sidebar.Labels(
            name: "Menu",
            toggle: "Hide or show the sidebar",
            close: "Close the menu",
            account: "Your menu",
            guest: "Guest",
            absent: "Not signed in"
        )
        static let byHandRow = HTML.Site.Sidebar.Row(.init("Packages", to: "/packages"), glyph: HTML.Site.Glyph.side)
        static let byHandGuest = HTML.Site.Person.guest(entrance: .init("Sign in", to: "/sign-in"))
        static let byHandSidebar = HTML.Site.Sidebar(
            mark: .init("example", to: "/"),
            rows: [byHandRow],
            person: byHandGuest,
            menu: [.item(.init(byHandLink))],
            labels: byHandLabels
        )
        static let byHandFinderLabels = HTML.Site.Finder.Labels(
            name: "Find",
            placeholder: "Find a page",
            close: "Close",
            move: "Move",
            open: "Open",
            shut: "Shut"
        )
        static let byHandFinder = HTML.Site.Finder(action: "/find", source: "/find.json", labels: byHandFinderLabels)
        static let byHandFrame = HTML.Site.Frame(sidebar: byHandSidebar, notice: "A notice.", footer: [byHandLink])
        static let byHandSite = HTML.Site(theme: .plain, style: .inline("body{margin:0}"))
        static let byHandColor = CSS.Color(light: .hex("ffffff"), dark: .hex("000000"))
        static let byHandEnglish = IETF.BCP.`47`.Tag.en

        @Test
        func `The navigation bar, its strip and its view`() {
            Self.record("HTML.Site.Bar.Strip.init(open:title:trailing:)", expected: 0) {
                Benchmark.consume(
                    HTML.Site.Bar.Strip(open: "Open") {
                        HTML.Text("Title")
                    } trailing: {
                        HTML.Empty()
                    }
                )
            }
            let strip = HTML.Site.Bar.Strip(open: "Open") {
                HTML.Text("Title")
            } trailing: {
                HTML.Empty()
            }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Bar.Strip.body", expected: 24) { Benchmark.consume(strip.body) }
            Self.record("HTML.Site.Bar.init(mark:open:trailing:)", expected: 0) {
                Benchmark.consume(HTML.Site.Bar(mark: Self.byHandLink, open: "Open"))
            }
            Self.record("HTML.Site.Bar.init(_:)", expected: 0) { Benchmark.consume(HTML.Site.Bar(Self.byHandSidebar)) }
            let bar = HTML.Site.Bar(Self.byHandSidebar)
            Self.record("HTML.Site.Bar.View.init(_:)", expected: 0) { Benchmark.consume(HTML.Site.Bar.View(bar)) }
            let view = HTML.Site.Bar.View(bar)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Bar.View.body", expected: 24) { Benchmark.consume(view.body) }
        }

        @Test
        func `The finder's parts`() {
            let art = HTML.Site.Finder.Art(HTML.Site.Glyph.side)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Art.body", expected: 3) { Benchmark.consume(art.body) }
            Self.record("HTML.Site.Finder.Group.init(_:most:glyph:options:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Group("Pages") { HTML.Text("x") })
            }
            let group = HTML.Site.Finder.Group("Pages") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Group.body", expected: 10) { Benchmark.consume(group.body) }
            Self.record("HTML.Site.Finder.Heading.init(_:trailing:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Heading("Pages") { HTML.Text("x") })
            }
            let heading = HTML.Site.Finder.Heading("Pages") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Heading.body", expected: 4) { Benchmark.consume(heading.body) }
            Self.record("HTML.Site.Finder.Option.init(_:name:note:words:art:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Option("/a", name: "A") { HTML.Text("x") })
            }
            let option = HTML.Site.Finder.Option("/a", name: "A", note: "Note", words: ["a"]) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Option.body", expected: 23) { Benchmark.consume(option.body) }
            Self.record("HTML.Site.Finder.Pill.init(_:art:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Pill(Self.byHandLink) { HTML.Text("x") })
            }
            Self.record("HTML.Site.Finder.Pill.init(_:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Pill(Self.byHandLink))
            }
            let pill = HTML.Site.Finder.Pill(Self.byHandLink) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Pill.body", expected: 14) { Benchmark.consume(pill.body) }
            Self.record("HTML.Site.Finder.Pills.init(content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Pills { HTML.Text("x") })
            }
            let pills = HTML.Site.Finder.Pills { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Pills.body", expected: 3) { Benchmark.consume(pills.body) }
            Self.record("HTML.Site.Finder.Results.init(none:groups:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Results(none: "None") { HTML.Text("x") })
            }
            let results = HTML.Site.Finder.Results(none: "None") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Results.body", expected: 9) { Benchmark.consume(results.body) }
            Self.record("HTML.Site.Finder.Start.init(content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.Start { HTML.Text("x") })
            }
            let start = HTML.Site.Finder.Start { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.Start.body", expected: 3) { Benchmark.consume(start.body) }
        }

        @Test
        func `The finder and its view`() {
            Self.record("HTML.Site.Finder.init(action:field:value:kept:source:labels:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder(action: "/find", source: "/find.json", labels: Self.byHandFinderLabels))
            }
            Self.record("HTML.Site.Finder.View.init(_:)", expected: 0) {
                Benchmark.consume(HTML.Site.Finder.View(Self.byHandFinder))
            }
            let view = HTML.Site.Finder.View(Self.byHandFinder)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Finder.View.body", expected: 66) { Benchmark.consume(view.body) }
        }

        @Test
        func `The frame, its shell, its view and its sheet`() {
            // CEILING: the stylesheet it renders to text.
            Self.record("HTML.Site.Frame.Sheet.text(_:adding:)", expected: 4520) {
                Benchmark.consume(HTML.Site.Frame.Sheet.text(.plain))
            }
            Self.record("HTML.Site.Frame.Shell.init(close:states:side:content:)", expected: 0) {
                Benchmark.consume(
                    HTML.Site.Frame.Shell(close: "Close") {
                        HTML.Text("side")
                    } content: {
                        HTML.Text("x")
                    }
                )
            }
            Self.record("HTML.Site.Frame.Shell.id", expected: 0) {
                Benchmark.consume(HTML.Site.Frame.Shell<HTML.Empty, HTML.Empty>.id)
            }
            let shell = HTML.Site.Frame.Shell(close: "Close") {
                HTML.Text("side")
            } content: {
                HTML.Text("x")
            }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Frame.Shell.body", expected: 25) { Benchmark.consume(shell.body) }
            Self.record("HTML.Site.Frame.View.init(_:width:current:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Frame.View(Self.byHandFrame) { HTML.Text("x") })
            }
            Self.record("HTML.Site.Frame.View.id", expected: 0) {
                Benchmark.consume(HTML.Site.Frame.View<HTML.Empty>.id)
            }
            let view = HTML.Site.Frame.View(Self.byHandFrame, current: "/packages") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Frame.View.body", expected: 24) { Benchmark.consume(view.body) }
            let bar = HTML.Site.Bar(Self.byHandSidebar)
            Self.record("HTML.Site.Frame.init(sidebar:bar:notice:footer:finder:)", expected: 0) {
                Benchmark.consume(HTML.Site.Frame(sidebar: Self.byHandSidebar, bar: bar))
            }
            Self.record("HTML.Site.Frame.init(sidebar:notice:footer:finder:)", expected: 0) {
                Benchmark.consume(HTML.Site.Frame(sidebar: Self.byHandSidebar))
            }
        }

        @Test
        func `A line glyph`() {
            // CEILING: the SVG it renders to bytes.
            Self.record("HTML.Site.Glyph.line(size:_:)", expected: 221) {
                Benchmark.consume(HTML.Site.Glyph.line { SVG.path(d: "M9 4v16") })
            }
        }

        @Test
        func `The menu's parts`() {
            let divider = HTML.Site.Menu.Divider()
            Self.record("HTML.Site.Menu.Divider.body", expected: 0) { Benchmark.consume(divider.body) }
            let entry = HTML.Site.Menu.Entry.item(.init(Self.byHandLink))
            Self.record("HTML.Site.Menu.Entry.body", expected: 0) { Benchmark.consume(entry.body) }
            let header = HTML.Site.Menu.Header("ada@example.com")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Menu.Header.body", expected: 3) { Benchmark.consume(header.body) }
            Self.record("HTML.Site.Menu.Item.init(_:glyph:hook:)", expected: 0) {
                Benchmark.consume(HTML.Site.Menu.Item(Self.byHandLink))
            }
            let item = HTML.Site.Menu.Item(Self.byHandLink, glyph: HTML.Site.Glyph.help)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Menu.Item.body", expected: 11) { Benchmark.consume(item.body) }
            let links = [Self.byHandLink]
            Self.record("HTML.Site.Menu.Submenu.init(_:glyph:links:)", expected: 0) {
                Benchmark.consume(HTML.Site.Menu.Submenu("Help", links: links))
            }
            let submenu = HTML.Site.Menu.Submenu("Help", links: links)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Menu.Submenu.body", expected: 20) { Benchmark.consume(submenu.body) }
            Self.record("HTML.Site.Menu.Way.init(_:hook:)", expected: 0) {
                Benchmark.consume(HTML.Site.Menu.Way(Self.byHandGuest))
            }
            let way = HTML.Site.Menu.Way(Self.byHandGuest)
            Self.record("HTML.Site.Menu.Way.body", expected: 0) { Benchmark.consume(way.body) }
        }

        @Test
        func `A member`() {
            let exit = HTML.Site.Person.Exit("Sign out", action: "/sign-out")
            Self.record("HTML.Site.Person.Member.init(name:picture:account:exit:)", expected: 0) {
                Benchmark.consume(HTML.Site.Person.Member(name: "Ada", account: Self.byHandLink, exit: exit))
            }
        }

        @Test
        func `A setting`() {
            Self.record("HTML.Site.Setting.init(site:frame:)", expected: 0) {
                Benchmark.consume(HTML.Site.Setting(site: Self.byHandSite, frame: Self.byHandFrame))
            }
            Self.record("HTML.Site.Setting.init(mark:labels:)", expected: 0) {
                Benchmark.consume(HTML.Site.Setting(mark: Self.byHandLink, labels: Self.byHandLabels))
            }
        }

        @Test
        func `The settings' page, row and section`() {
            Self.record("HTML.Site.Settings.Page.init(title:address:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Settings.Page(title: "Settings") { HTML.Text("x") })
            }
            let page = HTML.Site.Settings.Page(title: "Settings", address: "ada@example.com") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Settings.Page.body", expected: 8) { Benchmark.consume(page.body) }
            Self.record("HTML.Site.Settings.Row.init(_:control:)", expected: 0) {
                Benchmark.consume(HTML.Site.Settings.Row("Name") { HTML.Text("x") })
            }
            let row = HTML.Site.Settings.Row("Name") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Settings.Row.body", expected: 4) { Benchmark.consume(row.body) }
            Self.record("HTML.Site.Settings.Section.init(_:text:action:rows:)", expected: 0) {
                Benchmark.consume(HTML.Site.Settings.Section("Account") { HTML.Text("x") })
            }
            let section = HTML.Site.Settings.Section("Account", text: "Yours.", action: Self.byHandLink) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Settings.Section.body", expected: 16) { Benchmark.consume(section.body) }
        }

        @Test
        func `The sidebar's parts`() {
            let tip = HTML.Site.Sidebar.Tip("Hide", keys: "⌘B")
            Self.record("HTML.Site.Sidebar.Brand.init(toggle:mark:actions:)", expected: 0) {
                Benchmark.consume(
                    HTML.Site.Sidebar.Brand(toggle: tip) {
                        HTML.Text("x")
                    } actions: {
                        HTML.Empty()
                    }
                )
            }
            let brand = HTML.Site.Sidebar.Brand(toggle: tip) {
                HTML.Text("x")
            } actions: {
                HTML.Empty()
            }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Sidebar.Brand.body", expected: 24) { Benchmark.consume(brand.body) }
            Self.record("HTML.Site.Sidebar.Column.init(label:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Sidebar.Column(label: "Menu") { HTML.Text("x") })
            }
            let column = HTML.Site.Sidebar.Column(label: "Menu") { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Sidebar.Column.body", expected: 5) { Benchmark.consume(column.body) }
            Self.record("HTML.Site.Sidebar.Foot.init(name:note:label:avatar:aside:menu:)", expected: 0) {
                Benchmark.consume(
                    HTML.Site.Sidebar.Foot(name: "Ada", label: "Menu") {
                        HTML.Text("A")
                    } aside: {
                        HTML.Empty()
                    } menu: {
                        HTML.Empty()
                    }
                )
            }
            let foot = HTML.Site.Sidebar.Foot(name: "Ada", note: "Note", label: "Menu") {
                HTML.Text("A")
            } aside: {
                HTML.Empty()
            } menu: {
                HTML.Empty()
            }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Sidebar.Foot.body", expected: 34) { Benchmark.consume(foot.body) }
            Self.record("HTML.Site.Sidebar.Row.init(_:glyph:keys:hook:on:railed:)", expected: 0) {
                Benchmark.consume(HTML.Site.Sidebar.Row(Self.byHandLink, glyph: HTML.Site.Glyph.side))
            }
            Self.record("HTML.Site.Sidebar.Row.View.init(_:current:)", expected: 0) {
                Benchmark.consume(HTML.Site.Sidebar.Row.View(Self.byHandRow, current: "/packages"))
            }
            let row = HTML.Site.Sidebar.Row.View(Self.byHandRow, current: "/packages")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Sidebar.Row.View.body", expected: 19) { Benchmark.consume(row.body) }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Sidebar.Tip.body", expected: 5) { Benchmark.consume(tip.body) }
        }

        @Test
        func `The sidebar and its view`() {
            let rows = [Self.byHandRow]
            Self.record("HTML.Site.Sidebar.init(mark:logo:search:rows:person:menu:labels:)", expected: 0) {
                Benchmark.consume(HTML.Site.Sidebar(mark: Self.byHandLink, rows: rows, labels: Self.byHandLabels))
            }
            Self.record("HTML.Site.Sidebar.View.init(_:current:finds:)", expected: 0) {
                Benchmark.consume(HTML.Site.Sidebar.View(Self.byHandSidebar, current: "/packages"))
            }
            let view = HTML.Site.Sidebar.View(Self.byHandSidebar, current: "/packages")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Sidebar.View.body", expected: 38) { Benchmark.consume(view.body) }
        }

        @Test
        func `The theme switch`() {
            let themes = HTML.Site.Themes(name: "Theme", system: "System", light: "Light", dark: "Dark")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Themes.body", expected: 6) { Benchmark.consume(themes.body) }
        }

        @Test
        func `The baseline's script sources`() {
            // CEILING: the script's bytes, their digest and its base64 text, as W3C CSP3 states its hash of a string.
            Self.record("HTML.Site.Baseline.source(_:)", expected: 3) { Benchmark.consume(HTML.Site.Baseline.source("a")) }
        }

        @Test
        func `A row of actions`() {
            Self.record("HTML.Site.Actions.init(content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Actions { HTML.Text("Go") })
            }
            let actions = HTML.Site.Actions { HTML.Text("Go") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Actions.body", expected: 3) { Benchmark.consume(actions.body) }
        }

        @Test
        func `A cell`() {
            Self.record("HTML.Site.Cell.init(_:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Cell("Head") { HTML.Text("Text") })
            }
            let cell = HTML.Site.Cell("Head") { HTML.Text("Text") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Cell.body", expected: 5) { Benchmark.consume(cell.body) }
        }

        @Test
        func `A row of chips`() {
            let chips = HTML.Site.Chips([.init("Open", to: "/open", count: 3)], current: "/open")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Chips.body", expected: 19) { Benchmark.consume(chips.body) }
        }

        @Test
        func `A block of code`() {
            let code = HTML.Site.Code("swift build", copy: "Copy")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Code.body", expected: 24) { Benchmark.consume(code.body) }
        }

        @Test
        func `A document`() {
            Self.record("HTML.Site.Document.init(_:title:description:language:indexing:head:content:)", expected: 0) {
                Benchmark.consume(
                    HTML.Site.Document(Self.byHandSite, title: "Page", language: Self.byHandEnglish) {
                        HTML.Empty()
                    } content: {
                        HTML.Text("x")
                    }
                )
            }
            Self.record("HTML.Site.Document.init(_:title:description:language:indexing:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Document(Self.byHandSite, title: "Page", language: Self.byHandEnglish) { HTML.Text("x") })
            }
            let document = HTML.Site.Document(Self.byHandSite, title: "Page", language: Self.byHandEnglish) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Document.body", expected: 9) { Benchmark.consume(document.body) }
        }

        @Test
        func `An entry`() {
            let entry = HTML.Site.Entry("Use", text: "Use it well.")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Entry.body", expected: 1) { Benchmark.consume(entry.body) }
        }

        @Test
        func `A hidden field`() {
            let field = HTML.Site.Field(name: "return", value: "/home")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Field.body", expected: 4) { Benchmark.consume(field.body) }
        }

        @Test
        func `A form and its submit button`() {
            Self.record("HTML.Site.Form.init(action:method:fields:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Form(action: "/save") { HTML.Text("x") })
            }
            let form = HTML.Site.Form(action: "/save", fields: [.init(name: "a", value: "b")]) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Form.body", expected: 5) { Benchmark.consume(form.body) }
            let submit = HTML.Site.Submit("Save")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Submit.body", expected: 2) { Benchmark.consume(submit.body) }
        }

        @Test
        func `An input`() {
            let input = HTML.Site.Input("Email", name: "email", kind: .email, hint: "We send a code.")
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Input.body", expected: 21) { Benchmark.consume(input.body) }
        }

        @Test
        func `A row of languages`() {
            let ways = [HTML.Site.Languages.Way("English", to: "/en", in: Self.byHandEnglish)]
            Self.record("HTML.Site.Languages.Way.init(_:to:in:)", expected: 0) {
                Benchmark.consume(HTML.Site.Languages.Way("English", to: "/en", in: Self.byHandEnglish))
            }
            Self.record("HTML.Site.Languages.init(_:current:hook:)", expected: 0) {
                Benchmark.consume(HTML.Site.Languages(ways, current: Self.byHandEnglish))
            }
            let languages = HTML.Site.Languages(ways, current: Self.byHandEnglish)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Languages.body", expected: 16) { Benchmark.consume(languages.body) }
        }

        @Test
        func `A policy`() {
            let legal = HTML.Site.Legal("Terms", versionLine: "1 December 2026", entries: [.init("Use", text: "Use it well.")])
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Legal.body", expected: 9) { Benchmark.consume(legal.body) }
        }

        @Test
        func `A listing and its row`() {
            Self.record("HTML.Site.Listing.init(rows:)", expected: 0) {
                Benchmark.consume(HTML.Site.Listing { HTML.Text("x") })
            }
            let listing = HTML.Site.Listing { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Listing.body", expected: 3) { Benchmark.consume(listing.body) }
            Self.record("HTML.Site.Row.init(_:facts:id:opening:content:)", expected: 0) {
                Benchmark.consume(HTML.Site.Row("First") { HTML.Text("x") })
            }
            let row = HTML.Site.Row("First", facts: ["today"]) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Row.body", expected: 16) { Benchmark.consume(row.body) }
        }

        @Test
        func `A message`() {
            let message = HTML.Site.Message("Not found", text: "No page here.", link: .init("Home", to: "/"))
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Message.body", expected: 13) { Benchmark.consume(message.body) }
        }

        @Test
        func `A notice`() {
            Self.record("HTML.Site.Notice.init(_:kind:)", expected: 0) {
                Benchmark.consume(HTML.Site.Notice("Saved.", kind: .done))
            }
            let notice = HTML.Site.Notice("Saved.", kind: .done)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Notice.body", expected: 5) { Benchmark.consume(notice.body) }
        }

        @Test
        func `The sheet's paint`() {
            // CEILING: the colour values of W3C CSS it builds.
            Self.record("HTML.Site.Sheet.mixed(_:_:_:)", expected: 3) {
                Benchmark.consume(HTML.Site.Sheet.mixed(.hex("ffffff"), 40, .hex("000000")))
            }
            Self.record("HTML.Site.Sheet.face(_:_:_:line:)", expected: 0) {
                Benchmark.consume(HTML.Site.Sheet.face(.number(600), .px(16), "sans"))
            }
        }

        @Test
        func `The sheet's text`() {
            // CEILING: the stylesheet it renders to text.
            Self.record("HTML.Site.Sheet.text(_:adding:)", expected: 1494) {
                Benchmark.consume(HTML.Site.Sheet.text(.plain))
            }
        }

        @Test
        func `The stylesheet of a theme`() {
            // CEILING: the stylesheet it renders to text.
            Self.record("W3C.CSS.Stylesheet.init(_:)", expected: 93) {
                Benchmark.consume(W3C.CSS.Stylesheet(HTML.Theme.plain))
            }
        }

        @Test
        func `A table`() {
            Self.record("HTML.Site.Table.init(_:numbers:rows:)", expected: 0) {
                Benchmark.consume(HTML.Site.Table(["Name"]) { HTML.Text("x") })
            }
            let table = HTML.Site.Table(["Name", "Count"], numbers: [1]) { HTML.Text("x") }
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Site.Table.body", expected: 20) { Benchmark.consume(table.body) }
        }

        @Test
        func `A theme, its choice, its head and its switch`() {
            Self.record("HTML.Theme.Choice.init(_:label:glyph:)", expected: 0) {
                Benchmark.consume(HTML.Theme.Choice(.light, label: "Light", glyph: HTML.Text("L")))
            }
            let choice = HTML.Theme.Choice(.light, label: "Light", glyph: HTML.Text("L"))
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Theme.Choice.body", expected: 18) { Benchmark.consume(choice.body) }
            let head = HTML.Theme.Head(.plain)
            // CEILING: the elements, attributes and text html-render builds for this view.
            Self.record("HTML.Theme.Head.body", expected: 2) { Benchmark.consume(head.body) }
            let switching = HTML.Theme.Switching(.plain)
            Self.record("HTML.Theme.Switching.body", expected: 0) { Benchmark.consume(switching.body) }
            let palette = HTML.Theme.plain.palette
            Self.record(
                "HTML.Theme.Palette.init(page:surface:deep:raised:ink:soft:faint:line:onInk:accent:focus:ok:warn:danger:)",
                expected: 0
            ) {
                Benchmark.consume(
                    HTML.Theme.Palette(
                        page: Self.byHandColor,
                        surface: Self.byHandColor,
                        deep: Self.byHandColor,
                        raised: Self.byHandColor,
                        ink: Self.byHandColor,
                        soft: Self.byHandColor,
                        faint: Self.byHandColor,
                        line: Self.byHandColor,
                        onInk: Self.byHandColor,
                        accent: Self.byHandColor,
                        focus: Self.byHandColor,
                        ok: Self.byHandColor,
                        warn: Self.byHandColor,
                        danger: Self.byHandColor
                    )
                )
            }
            // CEILING: the array of declarations and their colour values.
            Self.record("HTML.Theme.Palette.declarations(_:in:)", expected: 29) {
                Benchmark.consume(HTML.Theme.Palette.declarations(palette, in: .light))
            }
            Self.record("HTML.Theme.init(palette:tokens:key:domain:)", expected: 0) {
                Benchmark.consume(HTML.Theme(palette: palette))
            }
        }

        @Test
        func `A hreflang of a language tag`() {
            let tag = IETF.BCP.`47`.Tag.nl
            Self.record("WHATWG.HTML.Hreflang.Attribute.init(language:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Hreflang.Attribute(language: tag))
            }
        }

        @Test
        func `A view interpolated into script text`() {
            let view = HTML.p { "Text" }
            // CEILING: the rendered bytes, their text, and the escaped template literal of ECMA 262.
            Self.record("String.StringInterpolation.appendInterpolation(html:)", expected: 11) {
                Benchmark.consume("\(html: view)")
            }
        }
    }
#endif
