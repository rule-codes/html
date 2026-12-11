#if SVG && CSS
    import HTML
    import HTML_CSS
    import HTML_SVG
    import HTML_Render_Test_Support
    import IETF_RFC_4648
    import SVG
    import W3C_SVG
    import Testing

    enum `HTML.Drawing Tests` {}

    extension `HTML.Drawing Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
        }
    }

    extension `HTML.Drawing Tests`.Test {
        @Suite struct `Edge Case` {}
    }

    extension `HTML.Drawing Tests`.Test.Unit {
        @Test
        func `HTML.Drawing renders correctly in HTML`() throws {
            let circle = try SVG.circle(cx: .quantized(50), cy: .quantized(50), r: .quantized(40))
            let html = HTML.div {
                HTML.h1 { "SVG Test" }

                HTML.Drawing {
                    svg(
                        width: 100,
                        height: 100
                    ) {
                        circle
                            .fill(.named("red"))
                            .stroke(.named("black"))
                            .strokeWidth(3)
                    }
                }
            }

            let renderedString = try String(html)

            #expect(renderedString.contains(#"<div>"#))
            #expect(renderedString.contains(#"<h1>SVG Test</h1>"#))
            #expect(renderedString.contains(#"<svg"#))
            #expect(renderedString.contains(#"width="100""#))
            #expect(renderedString.contains(#"height="100""#))
            #expect(renderedString.contains(#"<circle"#))
            #expect(renderedString.contains(#"cx="50""#))
            #expect(renderedString.contains(#"cy="50""#))
            #expect(renderedString.contains(#"r="40""#))
            #expect(renderedString.contains(#"fill="red""#))
            #expect(renderedString.contains(#"stroke="black""#))
            #expect(renderedString.contains(#"stroke-width="3""#))
            #expect(renderedString.contains(#"</svg>"#))
            #expect(renderedString.contains(#"</div>"#))
        }

        @Test
        func `Mixed HTML and SVG content`() throws {
            let html = HTML.div {
                HTML.p { "Before SVG" }

                HTML.Drawing {
                    svg(
                        viewBox: .init(
                            minX: .quantized(0),
                            minY: .quantized(0),
                            width: .quantized(100),
                            height: .quantized(100)
                        )
                    ) {
                        SVG.rect(x: .quantized(10), y: .quantized(10), width: .quantized(80), height: .quantized(80))
                            .fill(.named("green"))
                    }
                }

                HTML.p { "After SVG" }
            }

            let renderedString = try String(html)

            #expect(renderedString.contains("<p>Before SVG</p>"))
            #expect(renderedString.contains("<svg"))
            #expect(renderedString.contains("<rect"))
            #expect(renderedString.contains("</svg>"))
            #expect(renderedString.contains("<p>After SVG</p>"))
        }

        @Test
        func `img with SVG content as data URI`() throws {
            let circle = try SVG.circle(cx: .quantized(10), cy: .quantized(10), r: .quantized(8))
            let svgContent = svg(width: 20, height: 20) {
                circle
                    .fill(.named("orange"))
            }

            let html = HTML.div {
                HTML.img(svg: svgContent, alt: "Orange circle", encoding: .percent)
            }

            let renderedString = try String(html)

            #expect(renderedString.contains("<img"))
            #expect(renderedString.contains("alt=\"Orange circle\""))
            #expect(renderedString.contains("data:image/svg+xml;charset=utf-8,"))
            #expect(renderedString.contains("%3Csvg"))
            #expect(renderedString.contains("%3Ccircle"))
        }

        @Test
        func `img with SVG content as base64`() throws {
            let circle = try SVG.circle(cx: .quantized(10), cy: .quantized(10), r: .quantized(8))
            let svgContent = svg(width: 20, height: 20) {
                circle
                    .fill(.named("purple"))
            }

            let html = HTML.div {
                HTML.img(svg: svgContent, alt: "Purple circle", encoding: .base64)
            }

            let renderedString = try String(html)

            #expect(renderedString.contains("<img"))
            #expect(renderedString.contains("alt=\"Purple circle\""))
            #expect(renderedString.contains("data:image/svg+xml;base64,"))
            #expect(!renderedString.contains("<svg"))
            #expect(!renderedString.contains("<circle"))
        }

        @Test
        func `img with raw SVG string as data URI`() throws {
            let svgString = """
                <svg width="30" height="30">
                    <rect x="5" y="5" width="20" height="20" fill="green"/>
                </svg>
                """

            let html = HTML.div {
                HTML.img(svg: SVG.Raw(svgString), alt: "Green square", encoding: .percent)
            }

            let renderedString = try String(html)

            #expect(renderedString.contains("<img"))
            #expect(renderedString.contains("alt=\"Green square\""))
            #expect(renderedString.contains("data:image/svg+xml;charset=utf-8,"))
            #expect(renderedString.contains("%3Csvg"))
            #expect(renderedString.contains("%3Crect"))
        }

        @Test
        func `img with raw SVG string as base64`() throws {
            let svgString = """
                <svg width="30" height="30">
                    <rect x="5" y="5" width="20" height="20" fill="blue"/>
                </svg>
                """

            let html = HTML.div {
                HTML.img(svg: SVG.Raw(svgString), alt: "Blue square", encoding: .base64)
            }

            let renderedString = try String(html)

            #expect(renderedString.contains("<img"))
            #expect(renderedString.contains("alt=\"Blue square\""))
            #expect(renderedString.contains("data:image/svg+xml;base64,"))
            #expect(!renderedString.contains("<svg"))
            #expect(!renderedString.contains("<rect"))

            let prefix = "data:image/svg+xml;base64,"
            let prefixStart = try #require(
                renderedString.indices.first { renderedString[$0...].hasPrefix(prefix) }
            )
            let payloadStart = renderedString.index(prefixStart, offsetBy: prefix.count)
            let payload = renderedString[payloadStart...]
            let payloadEnd = try #require(payload.firstIndex(of: "\""))
            let bytes = try #require(
                IETF.RFC.`4648`.Base64.decode(payload[..<payloadEnd], strictness: .strict)
            )
            let decoded = try #require(String(validating: bytes.map(\.underlying), as: UTF8.self))
            #expect(decoded.contains("<svg"))
            #expect(decoded.contains("<rect"))
            #expect(decoded.contains("blue"))
        }
    }

    extension `HTML.Drawing Tests`.Test {
        @Suite struct Integration {}
    }

    extension `HTML.Drawing Tests`.Test.Integration {
        @Test
        func `HTML.Drawing within styled HTML document renders complete output`() throws {
            let circle = try SVG.circle(cx: .quantized(100), cy: .quantized(100), r: .quantized(80))
            let document = HTML.Document {
                HTML.div {
                    HTML.h1 { "SVG Integration" }
                        .css
                        .fontSize(.px(24))
                        .color(CSS.Color(light: .hex("333333"), dark: .hex("cccccc")))

                    HTML.Drawing {
                        svg(width: 200, height: 200) {
                            circle
                                .fill(.named("blue"))
                                .stroke(.named("navy"))
                                .strokeWidth(2)
                        }
                    }

                    HTML.p { "Caption below SVG" }
                        .css
                        .textAlign(.center)
                        .marginTop(.px(8))
                }
                .css
                .padding(.rem(2))
                .maxWidth(.px(600))
                .margin(.auto)
            } head: {
                HTML.title { "SVG Integration Test" }
                HTML.meta(charset: .utf8)
            }

            let rendered = try String(document)

            #expect(rendered.contains("<!doctype html>"))
            #expect(rendered.contains("<html>"))
            #expect(rendered.contains("<head>"))
            #expect(rendered.contains("<body>"))

            #expect(rendered.contains("<style>"))
            #expect(rendered.contains("font-size"))
            #expect(rendered.contains("text-align"))

            #expect(rendered.contains("<svg"))
            #expect(rendered.contains("<circle"))
            #expect(rendered.contains("</svg>"))

            #expect(rendered.contains("<h1"))
            #expect(rendered.contains("SVG Integration"))
            #expect(rendered.contains("Caption below SVG"))
        }

        @Test
        func `multiple SVG elements coexist in a single document`() throws {
            let circle = try SVG.circle(cx: .quantized(25), cy: .quantized(25), r: .quantized(20))
            let second = try SVG.circle(cx: .quantized(15), cy: .quantized(15), r: .quantized(10))
            let document = HTML.Document {
                HTML.div {
                    HTML.Drawing {
                        svg(width: 50, height: 50) {
                            circle
                                .fill(.named("red"))
                        }
                    }

                    HTML.Drawing {
                        svg(width: 50, height: 50) {
                            SVG.rect(x: .quantized(5), y: .quantized(5), width: .quantized(40), height: .quantized(40))
                                .fill(.named("green"))
                        }
                    }

                    HTML.img(
                        svg: svg(width: 30, height: 30) {
                            second
                                .fill(.named("blue"))
                        },
                        alt: "Blue dot",
                        encoding: .base64
                    )
                }
            }

            let rendered = try String(document)

            #expect(rendered.contains("fill=\"red\""))
            #expect(rendered.contains("fill=\"green\""))

            #expect(rendered.contains("data:image/svg+xml;base64,"))
            #expect(rendered.contains("alt=\"Blue dot\""))
        }
    }

    extension `HTML.Drawing Tests`.Test.Unit {
        @Test
        func `a drawing kept in a constant renders the same each time it is shown`() throws {
            let circle = try SVG.circle(cx: .quantized(8), cy: .quantized(8), r: .quantized(7))
            let drawing = HTML.Drawing {
                svg(width: 16, height: 16) {
                    circle.fill(.none).stroke(.currentColor)
                }
            }
            let once = try String(HTML.div { drawing })
            let twice = try String(HTML.div { drawing })
            #expect(once == twice)
            #expect(once.contains(#"stroke="currentColor""#))
        }

        @Test
        func `an SVG element takes its style from typed CSS declarations`() throws {
            let circle = try SVG.circle(cx: .quantized(8), cy: .quantized(8), r: .quantized(7))
            let page = try String(
                HTML.Drawing {
                    circle
                        .style { $0.fill(.color(.variable("bg"))).opacity(0.5) }
                }
            )
            #expect(page.contains(#"style="fill:var(--bg);opacity:0.5""#))
        }
    }

    extension `HTML.Drawing Tests`.Test.Unit {
        @Test
        func `an HTML element takes its style attribute from typed CSS declarations`() throws {
            let page = try String(HTML.div { "x" }.style { $0.width(.px(40)).opacity(0.5) })
            #expect(page.contains(#"style="width:40px;opacity:0.5""#))
        }

        @Test
        func `two drawings are equal when they render the same`() throws {
            let circle = try SVG.circle(cx: 10, cy: 10, r: 8)
            let second = try SVG.circle(cx: 10, cy: 10, r: 8)
            let third = try SVG.circle(cx: 10, cy: 10, r: 4)
            let one = HTML.Drawing { svg(width: 20, height: 20) { circle } }
            let same = HTML.Drawing { svg(width: 20, height: 20) { second } }
            let other = HTML.Drawing { svg(width: 20, height: 20) { third } }
            #expect(one == same)
            #expect(one != other)
        }
    }
#endif
