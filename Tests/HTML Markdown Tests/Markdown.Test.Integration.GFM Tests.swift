#if Markdown
    import HTML_Markdown
    import HTML_Test_Support
    import Testing

    extension `Markdown Tests`.Test.Integration {
        @Suite
        struct GFM {
            static func html(_ markdown: String) throws(HTML.Render.Configuration.Error) -> String {
                try String(Markdown.HTML.Render { markdown })
            }

            @Test
            func `a table renders its head and body`() throws {
                let html = try Self.html("| a | b |\n| :- | -: |\n| 1 | 2 |")
                #expect(html.contains("<table>"))
                #expect(html.contains("<th align=\"left\">a</th>"))
                #expect(html.contains("<th align=\"right\">b</th>"))
                #expect(html.contains("<td align=\"left\">1</td>"))
                #expect(html.contains("<td align=\"right\">2</td>"))
                #expect(!html.contains("| a |"))
            }

            @Test
            func `strikethrough renders as s`() throws {
                let html = try Self.html("~~gone~~ here")
                #expect(html.contains("<s>gone</s>"))
                #expect(!html.contains("~~"))
            }

            @Test
            func `a task list item renders a disabled checkbox`() throws {
                let html = try Self.html("- [ ] open\n- [x] done")
                #expect(html.contains("<input disabled type=\"checkbox\">"))
                #expect(html.contains("<input checked disabled type=\"checkbox\">"))
                #expect(!html.contains("[ ]"))
                #expect(!html.contains("[x]"))
            }

            @Test
            func `an extended autolink renders as a link`() throws {
                let html = try Self.html("Visit www.example.com or mail me@example.com.")
                #expect(html.contains("href=\"http://www.example.com\""))
                #expect(html.contains("href=\"mailto:me@example.com\""))
            }
        }
    }
#endif
