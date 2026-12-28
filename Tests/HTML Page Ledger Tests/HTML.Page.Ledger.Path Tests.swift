#if Ledger
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger.Path Tests` {
        @Test(arguments: [("terms/", "/terms/"), ("/terms/", "/terms/"), ("terms/index.html", "/terms/"), ("", "/"), ("/style.css", "/style.css")])
        func `a path starts at the root and names a folder without its index`(written: String, text: String) {
            #expect(HTML.Page.Ledger.Path(written).text == text)
        }
    }
#endif
