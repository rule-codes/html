#if Markdown
    import Markdown_HTML_Render
    import Testing

    extension `Markdown Tests`.Test.Performance {
        @Suite
        struct `Slug Generation` {
            @Test
            func `generate slugs from varied headings`() {
                let gen = Markdown.HTML.Render.Configuration.Slug.default
                for i in 0..<1_000 {
                    let input = Markdown.HTML.Render.Configuration.Slug.Input(
                        text: "Heading Number \(i)",
                        existingSlugs: []
                    )
                    _ = gen.generate(input)
                }
            }
        }
    }
#endif
