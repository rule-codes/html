#if Ledger
    import Cardinal
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger.Prose Tests` {
        @Test func `prices, addresses, abbreviations and line ends count as a reader takes them`() {
            let prose = HTML.Page.Ledger.Prose(
                "The lantern costs €19 a year. It’s simple: write to a.b@c.com or see and/or read.\n Little people agree \n €€ e.g. the 'time'. Done"
            )
            #expect([prose.words, prose.sentences, prose.syllables] == [24, 7, 29])
            #expect(abs(prose.ease - 101.13) < 1e-9)
        }

        @Test func `text without a word reads easily`() {
            #expect(HTML.Page.Ledger.Prose(" ... ").ease == 100)
        }
    }
#endif
