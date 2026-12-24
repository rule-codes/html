#if CSS
    import HTML_CSS
    import Testing
    import W3C_CSS_Display

    @Suite
    struct `HTML.Style.Raw Tests` {
        @Test
        func `a raw style writes its text for the property of its type`() {
            let raw = HTML.Style.Raw<W3C.CSS.Display>("flex")
            #expect(HTML.Style.Raw<W3C.CSS.Display>.property == "display")
            #expect(raw.description == "flex")
            #expect(HTML.Style.Raw<W3C.CSS.Display>.global(.initial).description == "initial")
        }
    }
#endif
