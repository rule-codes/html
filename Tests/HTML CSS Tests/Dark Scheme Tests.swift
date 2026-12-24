#if CSS
    import HTML_CSS
    import CSS
    import CSS_Theming
    import HTML
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Color
    import W3C_CSS_Media_Queries
    import W3C_CSS_Selectors
    import W3C_CSS_Values

    enum `Dark Scheme Tests` {}

    extension `Dark Scheme Tests` {
        @Suite
        struct `One Declaration With light-dark` {

            static let pair = CSS.Color(light: .named(.black), dark: .named(.white))

            @Test
            func `a colour pair is one light-dark declaration`() throws {
                let html = try String(HTML.Document { tag("p").css.color(Self.pair) })
                #expect(html.contains("color:light-dark(black, white)"))
                #expect(!html.contains("prefers-color-scheme"))
            }

            @Test
            func `a colour pair inside print stays under print alone`() throws {
                let html = try String(
                    HTML.Document {
                        tag("p").css.media(.print) { $0.color(Self.pair) }
                    }
                )
                #expect(html.contains("@media print{"))
                #expect(html.contains("color:light-dark(black, white)"))
                #expect(!html.contains("prefers-color-scheme"))
            }

            @Test
            func `a border pair is one declaration with the colour as light-dark`() throws {
                let html = try String(
                    HTML.Document { tag("p").css.border(width: .px(1), color: Self.pair) }
                )
                #expect(html.contains("light-dark(black, white)"))
                #expect(!html.contains("prefers-color-scheme"))
            }

            @Test
            func `a single colour declares one plain value`() throws {
                let html = try String(HTML.Document { tag("p").css.color(CSS.Color(.named(.black))) })
                #expect(html.contains("color:black"))
                #expect(!html.contains("light-dark"))
            }

            @Test
            func `a dark modifier inside print joins the two queries`() throws {
                let html = try String(
                    HTML.Document {
                        tag("p").css.media(.print) { $0.dark { $0.opacity(0.5) } }
                    }
                )
                #expect(html.contains("@media print and (prefers-color-scheme: dark)"))
            }
        }
    }

    extension `Dark Scheme Tests` {
        @Suite
        struct `Media Presets` {

            @Test
            func `retina is the standard resolution query`() {
                #expect(HTML.Style.Rule.At.Media.retina.rawValue == "@media (min-resolution: 2dppx)")
            }

            @Test
            func `the presets are the typed media queries, written the same`() {
                #expect(HTML.Style.Rule.At.Media.desktop.rawValue == "@media only screen and (min-width: 832px)")
                #expect(
                    HTML.Style.Rule.At.Media.tablet.rawValue
                        == "@media only screen and (min-width: 768px) and (max-width: 1024px)"
                )
                #expect(HTML.Style.Rule.At.Media.dark.rawValue == "@media (prefers-color-scheme: dark)")
            }
        }
    }

    extension `Dark Scheme Tests` {
        @Suite
        struct `List Style Reset` {

            @Test
            func `reset removes the indent on the side the list starts`() throws {
                let rule = W3C.CSS.Rule(.type("ul")) { $0.listStyle(.reset) }
                #expect(W3C.CSS.Stylesheet.Formatter()(rule) == "ul{list-style:none;padding-inline-start:0px}")
            }
        }
    }
#endif
