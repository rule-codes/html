#if CSS
    import HTML
    import HTML_CSS
    import HTML_Test_Support
    import Testing

    @Suite struct `HTML.Laws+HTML.Declared Tests` {
        @Test
        func `a document carries what a view declares`() throws {
            #expect(try HTML.Laws.carries(HTML.Empty().css.display(.none).opacity(0)))
        }
    }
#endif
