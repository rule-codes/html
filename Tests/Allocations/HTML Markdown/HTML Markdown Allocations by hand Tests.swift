#if Markdown
    #if (os(macOS) || os(Linux)) && !DEBUG
        import Benchmark
        import CommonMark
        import CSS
        import HTML_Markdown
        import Markdown
        import Testing

        extension Allocations {
            @Test
            func `adding directives keeps one closure`() {
                let directives = Markdown.HTML.Render.Configuration.Directives.`default`
                Self.record("Markdown.HTML.Render.Configuration.Directives.adding(_:)", expected: 1) {
                    Benchmark.consume(directives.adding(directives))
                }
            }

            @Test
            func `a prefixed slug keeps one closure`() {
                Self.record("Markdown.HTML.Render.Configuration.Slug.prefixed(_:)", expected: 1) {
                    Benchmark.consume(Markdown.HTML.Render.Configuration.Slug.prefixed("a"))
                }
            }

            @Test
            func `a custom slug keeps one closure`() {
                Self.record("Markdown.HTML.Render.Configuration.Slug.custom(_:)", expected: 1) {
                    Benchmark.consume(Markdown.HTML.Render.Configuration.Slug.custom { $0 })
                }
            }

            @Test
            func `adding a diagnostic level keeps one closure`() {
                let diagnostic = Markdown.HTML.Render.Configuration.Style.Diagnostic.`default`
                Self.record("Markdown.HTML.Render.Configuration.Style.Diagnostic.adding(_:_:)", expected: 1) {
                    Benchmark.consume(diagnostic.adding("a", .error))
                }
            }

            @Test
            func `adding a quote style keeps one closure`() {
                let quote = Markdown.HTML.Render.Configuration.Style.Quote.`default`
                Self.record(
                    "Markdown.HTML.Render.Configuration.Style.Quote.adding(_:backgroundColor:borderColor:)",
                    expected: 1
                ) {
                    Benchmark.consume(quote.adding("a", backgroundColor: .gray100, borderColor: .gray100))
                }
            }

            @Test
            func `a render view takes its markdown without allocating`() {
                Self.record("Markdown.HTML.Render.init(configuration:rendering:previewOnly:_:)", expected: 0) {
                    Benchmark.consume(Markdown.HTML.Render { return "a" })
                }
            }

            @Test
            func `what parsing Markdown builds`() {
                let document = CommonMark.Document(html: "<p>a</p>")
                let view = CommonMark.Document.View(document)
                // CEILING: the fragment it reads from the document and the views it builds from it.
                Self.record("CommonMark.Document.View.body", expected: 6) { Benchmark.consume(view.body) }
                // CEILING: the document it parses to read the text out of.
                Self.record("String.init(stripping: String)", expected: 5) {
                    Benchmark.consume(String(stripping: "# Title"))
                }
                // CEILING: the document it parses, the walk over it and the sections it answers.
                Self.record("Markdown.HTML.Render.sections(in:configuration:)", expected: 30) {
                    Benchmark.consume(Markdown.HTML.Render.sections(in: "## Title\n\n@T(1:00)"))
                }
            }
        }
    #endif
#endif
