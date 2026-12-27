#if CSS
    import CSS
    import HTML
    import HTML_CSS
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Values

    private func style(_ view: sending some HTML.View) throws -> String {
        try String(HTML.Document { view })
    }

    private func declarations(_ property: String, in html: String) -> Set<String> {
        Set(html.matches(of: /(margin|padding)[a-z-]*:[^;}]+/).map { String($0.0) }.filter { $0.hasPrefix(property) })
    }

    @Suite
    struct `HTML.CSS Theming Tests` {

        private let one: W3C.CSS.LengthPercentage = .px(1)
        private let two: W3C.CSS.LengthPercentage = .px(2)

        @Test
        func `each side given alone declares that side only`() throws {
            let tag = tag("div").css
            #expect(try declarations("margin", in: style(tag.margin(top: one))) == ["margin-top:1px"])
            #expect(try declarations("margin", in: style(tag.margin(right: one))) == ["margin-right:1px"])
            #expect(try declarations("margin", in: style(tag.margin(bottom: one))) == ["margin-bottom:1px"])
            #expect(try declarations("margin", in: style(tag.margin(left: one))) == ["margin-left:1px"])
            #expect(try declarations("padding", in: style(tag.padding(top: one))) == ["padding-top:1px"])
            #expect(try declarations("padding", in: style(tag.padding(right: one))) == ["padding-right:1px"])
            #expect(try declarations("padding", in: style(tag.padding(bottom: one))) == ["padding-bottom:1px"])
            #expect(try declarations("padding", in: style(tag.padding(left: one))) == ["padding-left:1px"])
        }

        @Test
        func `three sides of the four declare those three`() throws {
            let element = tag("div").css
            #expect(
                try declarations("margin", in: style(element.margin(top: one, right: one, bottom: two)))
                    == ["margin-top:1px", "margin-right:1px", "margin-bottom:2px"]
            )
            #expect(
                try declarations("padding", in: style(element.padding(top: one, right: one, bottom: two)))
                    == ["padding-top:1px", "padding-right:1px", "padding-bottom:2px"]
            )
        }

        @Test
        func `top, horizontal and bottom declare the sides given`() throws {
            let element = tag("div").css
            #expect(
                try declarations("margin", in: style(element.margin(horizontal: one, bottom: two)))
                    == ["margin-right:1px", "margin-left:1px", "margin-bottom:2px"]
            )
            #expect(
                try declarations("padding", in: style(element.padding(horizontal: one, bottom: two)))
                    == ["padding-right:1px", "padding-left:1px", "padding-bottom:2px"]
            )
            #expect(
                try declarations("margin", in: style(element.margin(top: one, bottom: two))) == ["margin-top:1px", "margin-bottom:2px"]
            )
            #expect(
                try declarations("padding", in: style(element.padding(top: one, bottom: two))) == ["padding-top:1px", "padding-bottom:2px"]
            )
        }

        @Test
        func `equal pairs of sides are written as a shorthand`() throws {
            let element = tag("div").css
            #expect(try declarations("margin", in: style(element.margin(top: one, right: one, bottom: one, left: one))) == ["margin:1px"])
            #expect(try declarations("margin", in: style(element.margin(top: one, right: two, bottom: one, left: two))) == ["margin:1px 2px"])
            #expect(try declarations("margin", in: style(element.margin(top: one, right: one, bottom: two, left: one))) == ["margin:1px 1px 2px 1px"])
            #expect(try declarations("padding", in: style(element.padding(top: one, right: one, bottom: one, left: one))) == ["padding:1px"])
        }

        @Test
        func `a block, inline or flow-relative side given alone declares that side only`() throws {
            let element = tag("div").css
            #expect(try declarations("margin", in: style(element.margin(blockEnd: one))) == ["margin-block-end:1px"])
            #expect(try declarations("margin", in: style(element.margin(inlineStart: one))) == ["margin-inline-start:1px"])
            #expect(try declarations("padding", in: style(element.padding(inline: one))) == ["padding-inline:1px"])
            #expect(try declarations("padding", in: style(element.padding(blockStart: one))) == ["padding-block-start:1px"])
            #expect(try declarations("padding", in: style(element.padding(blockEnd: one))) == ["padding-block-end:1px"])
            #expect(try declarations("padding", in: style(element.padding(inlineEnd: one))) == ["padding-inline-end:1px"])
        }
    }
#endif
