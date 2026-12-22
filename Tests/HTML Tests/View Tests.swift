#if CSS && SVG
    import HTML
    import HTML_CSS
    import HTML_SVG
    import SVG
    import Testing
    import W3C_SVG

    enum `View Tests` {}

    extension `View Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
        }
    }

    extension `View Tests`.Test.Unit {
        @Test
        func `a submit button has the submit type`() throws {
            let button = try String(HTML.Button.Element.submit { "Send" })
            #expect(button.contains(#"type="submit""#))
            #expect(button.contains("Send"))
        }

        @Test
        func `onclick is written as an attribute`() throws {
            let view = try String(HTML.p { "a" }.onclick("go()"))
            #expect(view.contains(#"onclick="go()""#))
        }

        @Test
        func `if let applies only when there is a value`() throws {
            let some = try String(HTML.p { "a" }.if(let: "x" as String?) { view, value in view.onclick(value) })
            let none = try String(HTML.p { "a" }.if(let: nil as String?) { view, value in view.onclick(value) })
            #expect(some.contains(#"onclick="x""#))
            #expect(!none.contains("onclick"))
        }

        @Test
        func `a view interpolates into a string as a template literal`() {
            let script = "\(html: HTML.p { "a" })"
            #expect(script.contains("<p>a"))
        }

        @Test
        func `the colour between black and white is grey`() throws {
            let grey = try #require(CSS.Color.midpoint(from: .init(.hex("000000")), to: .init(.hex("FFFFFF"))))
            #expect(grey.light.description == W3C.CSS.Color.rgb(red: 127, green: 127, blue: 127).description)
        }

        @Test
        func `the readable colour contrasts with its background`() {
            let black = W3C.CSS.Color.hex("000000").description
            let white = W3C.CSS.Color.hex("FFFFFF").description
            #expect(CSS.Color.readable(on: .init(.hex("FFFFFF"))).light.description == black)
            #expect(CSS.Color.readable(on: .init(.hex("000000"))).light.description == white)
            #expect(CSS.Color.readable(on: .init(.currentColor)).light.description == black)
        }

        @Test
        func `a gradient runs from the bottom colour to the top one`() throws {
            let bottom = CSS.Color(.hex("000000"))
            let top = CSS.Color(.hex("FFFFFF"))
            let two = try String(HTML.Document { HTML.div {}.gradient(bottom: bottom, top: top) })
            let three = try String(HTML.Document { HTML.div {}.gradient(bottom: bottom, middle: top, top: bottom) })
            #expect(two.contains("linear-gradient(0deg, "))
            #expect(three.contains(" 50%, "))
        }

        @Test
        func `actions, a form and a submit button draw their parts`() throws {
            let actions = try String(HTML.Site.Actions { HTML.p { "a" } })
            #expect(actions.contains("<p>a</p>"))
            let form = try String(
                HTML.Site.Form(action: "/go", fields: [.init(name: "n", value: "v")]) { HTML.p { "b" } }
            )
            #expect(form.contains(#"action="/go""#))
            #expect(form.contains(#"method="post""#))
            #expect(form.contains(#"name="n""#))
            #expect(form.contains("<p>b</p>"))
            let submit = try String(HTML.Site.Submit("Save", name: "do", value: "save"))
            #expect(submit.contains(#"type="submit""#))
            #expect(submit.contains(#"name="do""#))
            #expect(submit.contains("Save"))
        }

        @Test
        func `a policy's note, a third level entry and an empty notice are drawn`() throws {
            let policy = try String(
                HTML.Site.Legal("T", note: "Draft", version: "1", entries: [.init("Sub", text: "x", level: .third)])
            )
            #expect(policy.contains("<p>Draft</p>"))
            #expect(policy.contains("<h3>Sub</h3>"))
            #expect(try String(HTML.Site.Notice(nil, kind: .done)).contains(#"role="status""#))
            #expect(try String(HTML.Site.Notice(nil, kind: .problem)).contains(#"role="alert""#))
        }

        @Test
        func `the sheet mixes two colours and makes a font`() {
            let mixed = HTML.Site.Sheet.mixed(.hex("000000"), 25, .hex("FFFFFF"))
            #expect(mixed.description.hasPrefix("color-mix(in srgb"))
            let font = HTML.Site.Sheet.face(.bold, .px(12), .init("face"))
            #expect(font.description.contains("12px"))
        }

        @Test
        func `a drawing is made from a drawing value`() throws {
            let drawing = HTML.Drawing(svg(width: 4, height: 4) { SVG.circle(cx: 1, cy: 1, r: 1) })
            #expect(try String(drawing).contains("<svg"))
        }
    }
#endif
