#if CSS
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Color
    import W3C_CSS_Selectors
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private func missing(_ view: sending some HTML.View, _ declarations: [String]) throws -> [String] {
        let html = try String(HTML.Document { view })
        return declarations.filter { !html.contains($0) }
    }

    @Suite
    struct `HTML.CSS Border Tests` {

        private let red = W3C.CSS.Color.named(.red)

        @Test
        func `the font modifier declares every part of the font`() throws {
            let view = HTML.Empty().css.font(.body)

            #expect(try missing(view, ["font-family:", "font-size:1rem", "font-weight:", "line-height:1.5"]) == [])
        }

        @Test
        func `a border on some sides declares each of them`() throws {
            let css = HTML.Empty().css
            let all = css.border(width: .px(1), color: CSS.Color(.red))
            let some = css.border([.top, .left], width: .px(1))

            #expect(try missing(all, ["border:1px solid"]) == [])
            #expect(try missing(some, ["border-top:1px solid", "border-left:1px solid"]) == [])
        }

        @Test
        func `a border takes the dark color of its pair`() throws {
            let border = CSS.Border(width: .px(1), color: CSS.Color(red))
            let html = try String(HTML.Document { tag("div").css.border(border) })
            #expect(html.contains("border:1px solid red"))
        }

        @Test
        func `a stylesheet border takes the light color of a pair`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) { $0.border(width: .px(1), style: .solid, color: CSS.Color(red)) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{border:1px solid red}")
        }
    }
#endif
