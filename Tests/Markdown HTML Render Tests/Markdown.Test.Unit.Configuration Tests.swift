#if Markdown
    import Markdown_HTML_Render
    import Testing

    extension `Markdown Tests`.Test.Unit {
        @Suite
        struct `Configuration` {
            @Test
            func `default configuration provides all components`() {
                let config = Markdown.HTML.Render.Configuration.default
                _ = config.directives
                _ = config.style
                _ = config.slugGenerator
            }

            @Test
            func `custom configuration preserves provided values`() {
                let slugGen = Markdown.HTML.Render.Configuration.Slug.prefixed("test")
                let config = Markdown.HTML.Render.Configuration(slugGenerator: slugGen)

                let input = Markdown.HTML.Render.Configuration.Slug.Input(
                    text: "Hello World",
                    existingSlugs: []
                )
                let slug = config.slugGenerator.generate(input)
                #expect(slug == "test-hello-world")
            }

            @Test
            func `default static property matches memberwise default init`() {
                let fromStatic = Markdown.HTML.Render.Configuration.default
                let fromInit = Markdown.HTML.Render.Configuration()

                let input = Markdown.HTML.Render.Configuration.Slug.Input(
                    text: "Test Heading",
                    existingSlugs: []
                )
                #expect(
                    fromStatic.slugGenerator.generate(input) == fromInit.slugGenerator.generate(input)
                )
            }
        }
    }
#endif
