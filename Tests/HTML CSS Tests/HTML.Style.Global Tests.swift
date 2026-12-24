#if CSS
    import HTML_CSS
    import Testing
    import W3C_CSS_Display

    @Suite
    struct `HTML.Style.Global Tests` {
        @Test
        func `a global style declares the keyword for the property of its type`() {
            let inherited = HTML.Style.Global<W3C.CSS.Display>(.inherit)
            #expect(HTML.Style.Global<W3C.CSS.Display>.property == "display")
            #expect(inherited.description == "inherit")
            #expect(HTML.Style.Global<W3C.CSS.Display>.global(.initial).description == "initial")
        }
    }
#endif
