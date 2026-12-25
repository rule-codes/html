#if Markdown
    import CommonMark
    import HTML_Markdown
    import HTML_Test_Support
    import Testing

    extension `Markdown Tests`.Test.Integration {
        @Suite
        struct Document {
            static func html(_ document: CommonMark.Document) throws(HTML.Render.Configuration.Error) -> String {
                try String(CommonMark.Document.View(document))
            }

            @Test
            func `a document view draws its plain CommonMark HTML`() throws {
                let document = CommonMark.Document(CommonMark.Parser().parse("## Notes\n\nOne *two* [three](https://example.test \"T\").\n\n- a\n- b\n\n```swift\nlet x = 1 < 2\n```"))
                #expect(
                    try Self.html(document)
                        == "<h2>Notes</h2><p>One <em>two</em> <a title=\"T\" href=\"https://example.test\">three</a>.</p>"
                        + "<ul><li>a</li><li>b</li></ul><pre><code class=\"language-swift\">let x = 1 &lt; 2\n</code></pre>"
                )
            }
        }
    }
#endif
