#if CSS
    import HTML_CSS
    import CSS
    import CSS_Theming
    import HTML
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Positioning
    import W3C_CSS_Selectors
    import W3C_CSS_Values

    enum `Margin Tests` {}

    extension `Margin Tests` {
        @Suite
        struct `Rendering` {

            @Test
            func `equal left and right margins leave top and bottom untouched`() throws {
                let html = try String(
                    HTML.Document {
                        tag("div").css.margin(right: .px(8), left: .px(8))
                    }
                )
                #expect(html.contains("margin-right:8px"))
                #expect(html.contains("margin-left:8px"))
                #expect(!html.contains("margin:0px"))
            }
        }
    }

    extension `Margin Tests` {
        @Suite
        struct `Flow-Relative Sides` {

            @Test
            func `margin and padding by axis and by side`() {
                let rule = W3C.CSS.Rule(.class(Name.row)) {
                    $0.margin(block: .px(8), inline: .px(4))
                        .margin(blockStart: .px(1), inlineEnd: .px(2))
                        .padding(block: .px(3))
                        .padding(inlineStart: .px(5))
                }
                #expect(
                    W3C.CSS.Stylesheet.Formatter()(rule)
                        == ".row{margin-block:8px;margin-inline:4px;margin-block-start:1px;margin-inline-end:2px;padding-block:3px;padding-inline-start:5px}"
                )
            }

            @Test
            func `position by inset and size by axis`() {
                let rule = W3C.CSS.Rule(.class(Name.row)) {
                    $0.positioned(.absolute, insetBlockStart: .px(0), insetInlineEnd: .px(0))
                        .frame(inlineSize: .px(10), maxBlockSize: .px(20))
                }
                #expect(
                    W3C.CSS.Stylesheet.Formatter()(rule)
                        == ".row{position:absolute;inset-block-start:0px;inset-inline-end:0px;inline-size:10px;max-block-size:20px}"
                )
            }
        }
    }
#endif
