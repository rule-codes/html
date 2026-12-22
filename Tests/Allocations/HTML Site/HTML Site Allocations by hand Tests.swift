#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import HTML
    import HTML_CSS
    import HTML_SVG
    import HTML_Site
    import SVG
    import Testing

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
            Self.record("HTML.Site.Person.Member.init(name:account:exit:)", expected: 0) {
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
    }
#endif
