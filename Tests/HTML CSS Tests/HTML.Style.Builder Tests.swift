#if CSS
    import HTML
    import HTML_CSS
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Color
    import W3C_CSS_Display
    import W3C_CSS_Values

    @HTML.Style.Builder
    private func styled(
        _ css: HTML.CSS<HTML.Empty>,
        hidden: Bool?,
        displays: [W3C.CSS.Display]
    ) -> HTML.CSS<some HTML.View> {
        css.display(.flex)
        css.opacity(0)
        if let hidden, hidden {
            css.display(.none)
        }
        for display in displays {
            css.display(display)
        }
    }

    @Suite
    struct `HTML.Style.Builder Tests` {

        @Test
        func `a style builder renders every part it takes`() throws {
            let css = HTML.Empty().css
            let html = try String(HTML.Document { styled(css, hidden: true, displays: [.block]) })
            #expect(html.contains("display:flex"))
            #expect(html.contains("display:none"))
            #expect(html.contains("display:block"))
            let without = try String(HTML.Document { styled(css, hidden: nil, displays: []) })
            #expect(!without.contains("display:none"))
        }

        @Test
        func `a global keyword can be declared for any property`() throws {
            let html = try String(HTML.Document { tag("div").inlineStyle(W3C.CSS.Display.self, .inherit) })
            #expect(html.contains("display:inherit"))
            #expect(HTML.Style.Global<W3C.CSS.Display>.global(.initial).description == "initial")
            #expect(HTML.Style.Global<W3C.CSS.Display>.property == "display")
        }

        @Test
        func `a raw value and a named one take a global keyword as their value`() {
            #expect(HTML.Style.Raw<W3C.CSS.Display>.global(.initial).description == "initial")
            #expect(HTML.Style.Named.global(.initial).description == "initial")
            #expect(HTML.Style.Named.property.isEmpty)
        }
    }
#endif
