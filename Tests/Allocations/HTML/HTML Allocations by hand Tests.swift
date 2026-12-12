#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import IETF_RFC_5646
    import Testing
    import Translating

    extension Allocations {
        @Test
        func `A submit button`() {
            // CEILING: the whatwg-html button element it builds, with its content.
            Self.record(
                "HTML.Button.Element.submit(disabled:form:name:value:autofocus:formaction:formenctype:formmethod:formnovalidate:formtarget:popovertarget:popovertargetaction:content:)",
                expected: 14
            ) {
                Benchmark.consume(HTML.Button.Element.submit { "Send" })
            }
        }

        @Test
        func `A theme colour for light and dark`() {
            // CEILING: the group of its two meta elements.
            Self.record("HTML.Meta.Element.theme(light:dark:)", expected: 1) {
                Benchmark.consume(HTML.Meta.Element.theme(light: "#ffffff", dark: "#000000"))
            }
        }

        @Test
        func `A theme colour`() {
            Self.record("HTML.Meta.Element.theme(_:media:)", expected: 0) {
                Benchmark.consume(HTML.Meta.Element.theme("#ffffff", media: "print"))
            }
        }

        @Test
        func `A view changed only when a value is there`() {
            let view = HTML.p { "Text" }
            let value: Int? = 1
            Self.record("HTML.View.`if`(`let`:_:)", expected: 0) {
                Benchmark.consume(view.if(let: value) { view, _ in view })
            }
        }

        @Test
        func `A view with a click handler`() {
            let view = HTML.p { "Text" }
            // CEILING: the attribute html-render adds to the view.
            Self.record("HTML.View.onclick(_:)", expected: 2) { Benchmark.consume(view.onclick("go()")) }
        }

        @Test
        func `A canonical link`() {
            Self.record("HTML.Link.Element.canonical(_:)", expected: 0) {
                Benchmark.consume(HTML.Link.Element.canonical("/en/home"))
            }
        }

        @Test
        func `An alternate link in another language`() {
            Self.record("HTML.Link.Element.alternate(hreflang:href:)", expected: 0) {
                Benchmark.consume(HTML.Link.Element.alternate(hreflang: "nl", href: "/nl/home"))
            }
        }

        @Test
        func `A hreflang of a language tag`() {
            guard let tag = try? IETF.RFC.`5646`.Tag("nl") else { return }
            Self.record("HTML.Hreflang.Attribute.init(language:)", expected: 0) {
                Benchmark.consume(HTML.Hreflang.Attribute(language: tag))
            }
        }

        @Test
        func `A view interpolated into script text`() {
            let view = HTML.p { "Text" }
            // CEILING: the rendered bytes, their text, and the escaped template literal of ECMA 262.
            Self.record("String.StringInterpolation.appendInterpolation(html:)", expected: 11) {
                var interpolation = String.StringInterpolation(literalCapacity: 0, interpolationCount: 1)
                interpolation.appendInterpolation(html: view)
                Benchmark.consume(String(stringInterpolation: interpolation))
            }
        }

        @Test
        func `A text of a translated string`() {
            let text: Translating.Text = "Hello"
            Self.record("HTML.Text.init(_:)", expected: 0) { Benchmark.consume(HTML.Text(text)) }
        }
    }
#endif
