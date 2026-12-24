#if CSS
    import CSS
    import HTML
    import HTML_CSS
    import Testing
    import W3C_CSS_Animations
    import W3C_CSS_Cascade
    import W3C_CSS_Display
    import W3C_CSS_Fonts
    import W3C_CSS_Syntax
    import W3C_CSS_Transitions
    import W3C_CSS_Values

    @Suite
    struct `W3C.CSS.Rule Tests` {

        private let write = W3C.CSS.Stylesheet.Formatter()

        @Test
        func `a declaration under a selector or a media query nests in the rule`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) {
                $0.selector("li") { $0.opacity(1).display(.none) }
                    .media(.print) { $0.hover { $0.opacity(0) } }
            }
            let css = write(rule)
            #expect(css.contains("li &{opacity:1;display:none}"))
            #expect(css.contains("@media print{&:hover{opacity:0}}"))
        }

        @Test
        func `an at-rule that is no media query keeps its name and prelude`() {
            let supports = HTML.Style.Rule.At(rawValue: "@supports (display: grid)")
            let rule = W3C.CSS.Rule(.class(Name.row)) { css in
                HTML.Style.Rule.Context.$current.withValue(.init(atRule: supports)) {
                    css.display(.grid)
                }
            }
            #expect(write(rule).contains("@supports (display: grid){display:grid}"))
        }
    }
#endif
