#if CSS
    import HTML_CSS
    import Testing
    import W3C_CSS_Display

    @Suite
    struct `HTML.View Tests` {
        @Test
        func `a global keyword styles a view under the property of the type given`() {
            let view = HTML.Empty().inlineStyle(W3C.CSS.Display.self, .inherit)
            #expect(view.declared.map(\.declaration.description) == ["display:inherit"])
        }
    }
#endif
