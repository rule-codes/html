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

        @Test
        func `a border on the right and the bottom leaves the other sides alone`() throws {
            let some = HTML.Empty().css.border([.right, .bottom], width: .px(1))
            let html = try String(HTML.Document { some })
            #expect(html.contains("border-right:1px solid"))
            #expect(html.contains("border-bottom:1px solid"))
            #expect(!html.contains("border-top"))
            #expect(!html.contains("border-left"))
        }

        @Test
        func `no border, no margin and no padding declare nothing`() throws {
            let bare = try String(HTML.Document { tag("p") { "a" } })
            #expect(try String(HTML.Document { tag("p") { "a" }.css.border(nil) }) == bare)
            #expect(try String(HTML.Document { tag("p") { "a" }.css.margin(vertical: nil, horizontal: nil) }) == bare)
            #expect(try String(HTML.Document { tag("p") { "a" }.css.padding(vertical: nil, horizontal: nil) }) == bare)
        }

        @Test
        func `a list style other than the reset keeps the list's own padding`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) { $0.listStyle(CSS.List.Style.style(.none)) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{list-style:none}")
        }

        @Test
        func `four paddings are written in the shortest form that says them`() throws {
            let css = HTML.Empty().css
            #expect(try missing(css.padding(top: .px(1), right: .px(1), bottom: .px(1), left: .px(1)), ["padding:1px"]) == [])
            #expect(try missing(css.padding(top: .px(1), right: .px(2), bottom: .px(1), left: .px(2)), ["padding:1px 2px"]) == [])
            #expect(try missing(css.padding(top: .px(1), right: .px(2), bottom: .px(3), left: .px(2)), ["padding:1px 2px 3px 2px"]) == [])
            #expect(try missing(css.padding(top: .px(1), right: .px(2), bottom: .px(1), left: .px(4)), ["padding:1px 2px 1px 4px"]) == [])
        }

        @Test
        func `an at-rule other than a media query keeps its name and its condition`() {
            let context = HTML.Style.Rule.Context(atRule: .init(rawValue: "@container (min-width:9px)"))
            let rule = W3C.CSS.Rule(.class(Name.row)) { css in context.scoped { css.display(.block) } }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{@container (min-width:9px){display:block}}")
        }
    }
#endif
