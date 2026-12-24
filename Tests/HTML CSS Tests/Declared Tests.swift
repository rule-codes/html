#if CSS
    @testable import HTML_CSS
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Backgrounds
    import W3C_CSS_Color
    import W3C_CSS_Display
    import W3C_CSS_Filters
    import W3C_CSS_Flexbox
    import W3C_CSS_Fonts
    import W3C_CSS_Media_Queries
    import W3C_CSS_Text
    import W3C_CSS_Text_Decoration
    import W3C_CSS_Transforms
    import W3C_CSS_Transitions
    import W3C_CSS_UI
    import W3C_CSS_Values
    import W3C_CSS_Variables

    @Suite
    struct `Declared Tests` {

        @Test
        func `a none value is declared, not dropped as a missing value`() {
            let chain = HTML.Empty().css.display(.none).transform(.none).pointerEvents(.none)
            #expect(chain.declared.map(\.declaration.description) == ["display:none", "transform:none", "pointer-events:none"])
        }

        @Test
        func `a chain declares its properties in the order written, repeats included`() {
            let chain = HTML.Empty().css.display(.flex).opacity(0).display(.block)
            #expect(chain.declared.map(\.declaration.description) == ["display:flex", "opacity:0", "display:block"])
        }

        @Test
        func `a custom property is set by a typed variable`() {
            let side = W3C.CSS.Variable<W3C.CSS.Length>("side")
            let chain = HTML.Empty().css.set(side, .px(52) + .environment(.safeAreaInsetLeft, or: .px(0)))
            #expect(chain.declared.map(\.declaration.description) == ["--side:calc(52px + env(safe-area-inset-left, 0px))"])
        }

        @Test
        func `important marks the declaration written last`() {
            let chain = HTML.Empty().css.opacity(1).display(.none).important()
            #expect(chain.declared.map(\.declaration.description) == ["opacity:1", "display:none!important"])
        }

        @Test
        func `every step of a chain declares, a property's own none included`() {
            let chain = HTML.Empty().css.transition(.none).outline(.none).textDecoration(.none).border(W3C.CSS.Border.none).boxShadow(.none)
            #expect(
                chain.declared.map(\.declaration.description) == [
                    "transition:none 0s ease", "outline:none", "text-decoration:none", "border:none", "box-shadow:none",
                ]
            )
        }

        @Test
        func `a property takes a custom property in place of its value`() {
            let ink = W3C.CSS.Variable<W3C.CSS.Color>("ink")
            let wash = W3C.CSS.Variable<W3C.CSS.Opacity>("wash")
            let chain = HTML.Empty().css.color(.variable(ink)).background(.variable(ink)).opacity(.variable(wash, fallback: 1))
            #expect(chain.declared.map(\.declaration.description) == ["color:var(--ink)", "background:var(--ink)", "opacity:var(--wash, 1)"])
        }

        @Test
        func `a length is written as the CSS reads`() {
            let chain = HTML.Empty().css.fontSize(.px(13)).gap(.px(16)).fontSize(.clamp(.px(32), .vw(5), .px(42)))
            #expect(chain.declared.map(\.declaration.description) == ["font-size:13px", "gap:16px", "font-size:clamp(32px, 5vw, 42px)"])
        }

        @Test
        func `a property under the WebKit prefix keeps its typed value`() {
            let chain = HTML.Empty().css
                .webkit(W3C.CSS.BackdropFilter.blur(.px(8)))
                .webkit(W3C.CSS.LineClamp.lines(2))
                .webkit(W3C.CSS.BoxOrient.vertical)
                .display(.webkitBox)
                .webkitFontSmoothing(.antialiased)
            #expect(
                chain.declared.map(\.declaration.description) == [
                    "-webkit-backdrop-filter:blur(8px)", "-webkit-line-clamp:2", "-webkit-box-orient:vertical",
                    "display:-webkit-box", "-webkit-font-smoothing:antialiased",
                ]
            )
        }

        @Test
        func `a declaration keeps the modifier context it was written in`() {
            let chain = HTML.Empty().css
                .opacity(0)
                .hover { $0.opacity(1) }
                .media(.print) { $0.display(.none) }
            let declared = chain.declared
            #expect(declared.map(\.declaration.description) == ["opacity:0", "opacity:1", "display:none"])
            #expect(declared[0].isContextFree)
            #expect(declared[1].pseudo?.rawValue == ":hover")
            #expect(declared[1].atRule == nil)
            #expect(declared[2].atRule?.rawValue == "@media print")
        }

        @Test
        func `a media modifier inside another joins the two queries`() {
            let chain = HTML.Empty().css.media(.print) { $0.dark { $0.opacity(1) } }
            #expect(chain.declared.map { $0.atRule?.rawValue } == ["@media print and (prefers-color-scheme: dark)"])
        }
    }
#endif
