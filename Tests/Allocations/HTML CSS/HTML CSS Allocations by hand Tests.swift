#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import HTML
    import HTML_CSS
    import IETF_RFC_5646
    import Testing
    import Theme

    extension Allocations {
        static let byHandColor = CSS.Color(light: .hex("ffffff"), dark: .hex("000000"))
        static let byHandSite = HTML.Site(theme: .plain, style: .inline("body{margin:0}"))
        static let byHandEnglish = IETF.RFC.`5646`.Tag.en

        @Test
        func `The midpoint of two colours`() {
            let other = CSS.Color(light: .hex("000000"), dark: .hex("ffffff"))
            // CEILING: the colour values of W3C CSS it builds.
            Self.record("CSS.Color.midpoint(from:to:)", expected: 2) {
                Benchmark.consume(CSS.Color.midpoint(from: Self.byHandColor, to: other))
            }
        }

        @Test
        func `A colour readable on another`() {
            // CEILING: the colour values of W3C CSS it builds.
            Self.record("CSS.Color.readable(on:)", expected: 1) {
                Benchmark.consume(CSS.Color.readable(on: Self.byHandColor))
            }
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
            let legal = HTML.Site.Legal("Terms", version: "1 December 2026", entries: [.init("Use", text: "Use it well.")])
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
        func `A view with a style and a gradient`() {
            let view = HTML.p { "Text" }
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("HTML.View.style(_:)", expected: 21) {
                Benchmark.consume(view.style { $0.width(.px(40)) })
            }
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("HTML.View.gradient(bottom:top:)", expected: 20) {
                Benchmark.consume(view.gradient(bottom: Self.byHandColor, top: Self.byHandColor))
            }
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("HTML.View.gradient(bottom:middle:top:)", expected: 20) {
                Benchmark.consume(view.gradient(bottom: Self.byHandColor, middle: Self.byHandColor, top: Self.byHandColor))
            }
        }
    }
#endif
