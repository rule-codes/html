#if CSS
    import CSS
    import HTML
    @testable import HTML_CSS
    import Testing
    import W3C_CSS_Values

    @Suite
    struct `HTML.CSS Color Tests` {

        @Test
        func `every color modifier declares its property with both schemes of the color`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.color(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.backgroundColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.accentColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderBlockColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderBlockEndColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderBlockStartColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderBottomColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderInlineColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderInlineEndColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderInlineStartColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderLeftColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderRightColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.borderTopColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.caretColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.columnRuleColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.fill(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.floodColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.lightingColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.outlineColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.stopColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.stroke(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.textDecorationColor(light: .red, dark: .blue).declared.map(\.declaration.description)
            declared += css.textEmphasisColor(light: .red, dark: .blue).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "color:light-dark(#cc3333, #3399ff)",
                    "background-color:light-dark(#cc3333, #3399ff)",
                    "accent-color:light-dark(#cc3333, #3399ff)",
                    "border-block-color:light-dark(#cc3333, #3399ff)",
                    "border-block-end-color:light-dark(#cc3333, #3399ff)",
                    "border-block-start-color:light-dark(#cc3333, #3399ff)",
                    "border-bottom-color:light-dark(#cc3333, #3399ff)",
                    "border-color:light-dark(#cc3333, #3399ff)",
                    "border-inline-color:light-dark(#cc3333, #3399ff)",
                    "border-inline-end-color:light-dark(#cc3333, #3399ff)",
                    "border-inline-start-color:light-dark(#cc3333, #3399ff)",
                    "border-left-color:light-dark(#cc3333, #3399ff)",
                    "border-right-color:light-dark(#cc3333, #3399ff)",
                    "border-top-color:light-dark(#cc3333, #3399ff)",
                    "caret-color:light-dark(#cc3333, #3399ff)",
                    "column-rule-color:light-dark(#cc3333, #3399ff)",
                    "fill:light-dark(#cc3333, #3399ff)",
                    "flood-color:light-dark(#cc3333, #3399ff)",
                    "lighting-color:light-dark(#cc3333, #3399ff)",
                    "outline-color:light-dark(#cc3333, #3399ff)",
                    "stop-color:light-dark(#cc3333, #3399ff)",
                    "stroke:light-dark(#cc3333, #3399ff)",
                    "text-decoration-color:light-dark(#cc3333, #3399ff)",
                    "text-emphasis-color:light-dark(#cc3333, #3399ff)",
                ]
            )
        }
    }
#endif
