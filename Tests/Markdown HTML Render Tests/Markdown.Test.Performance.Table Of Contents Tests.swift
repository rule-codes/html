#if Markdown
    import Markdown_HTML_Render
    import Testing

    extension `Markdown Tests`.Test.Performance {
        @Suite
        struct `Table Of Contents` {
            @Test
            func `extract table of contents from 50 heading document 100 times`() {
                let content = (1...50).map { "## Section \($0)\n\nContent for section \($0)." }
                    .joined(separator: "\n\n")
                for _ in 0..<100 {
                    let toc = Markdown.HTML.Render.sections(in: content)
                    _ = toc.count
                }
            }

            @Test
            func `extract table of contents with timestamps 100 times`() {
                let content = (1...20).map { i in
                    "## Section \(i)\n@T(\(i):00)\nContent for section \(i)."
                }.joined(separator: "\n\n")
                for _ in 0..<100 {
                    let toc = Markdown.HTML.Render.sections(in: content)
                    _ = toc.count
                }
            }
        }
    }
#endif
