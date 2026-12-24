#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import Testing

    extension Allocations {
        @Test
        func `A submit button`() {
            // CEILING: the whatwg-html button element it builds, with its content.
            Self.record(
                "WHATWG.HTML.Button.Element.submit(disabled:form:name:value:autofocus:formaction:formenctype:formmethod:formnovalidate:formtarget:popovertarget:popovertargetaction:content:)",
                expected: 14
            ) {
                Benchmark.consume(WHATWG.HTML.Button.Element.submit { "Send" })
            }
        }

        @Test
        func `A theme colour for light and dark`() {
            // CEILING: the group of its two meta elements.
            Self.record("WHATWG.HTML.Meta.Element.theme(light:dark:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Meta.Element.theme(light: "#ffffff", dark: "#000000"))
            }
        }

        @Test
        func `A theme colour`() {
            Self.record("WHATWG.HTML.Meta.Element.theme(_:media:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Meta.Element.theme("#ffffff", media: "print"))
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
            Self.record("WHATWG.HTML.Link.Element.canonical(_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Link.Element.canonical("/en/home"))
            }
        }

        @Test
        func `An alternate link in another language`() {
            Self.record("WHATWG.HTML.Link.Element.alternate(hreflang:href:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Link.Element.alternate(hreflang: "nl", href: "/nl/home"))
            }
        }
    }
#endif
