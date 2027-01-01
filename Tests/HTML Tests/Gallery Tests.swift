#if Site
    import Cardinal
    import Highlighting
    import HTML
    import HTML_CSS
    import HTML_Site
    import Testing
    import Theme

    enum `Gallery Tests` {}

    extension `Gallery Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }

        static let cards = (0..<774).map { number in
            HTML.Site.Gallery.Card("card \(number)", to: "/packages/\(number)")
        }

        static func gallery(from offset: Cardinal) throws -> String {
            try String(HTML.Site.Gallery(cards, from: offset, name: "packages", address: { "/packages?from=\($0)" }))
        }

        static func count(_ part: String, in text: String) -> Int {
            text.split(separator: part, omittingEmptySubsequences: false).dropFirst().count
        }

        static func card(_ picture: HTML.Site.Gallery.Card.Picture) throws -> String {
            try String(HTML.Site.Gallery.Card("sql", to: "/sql", picture: picture))
        }

        static var chips: HTML.Site.Chips {
            .init(
                ["All", "Compositions", "Standards", "Atoms", "Extensions", "Forks", "Interfaces"].map { .init($0, to: "/packages?kind=\($0)") },
                current: "/packages?kind=All",
                label: "Kinds"
            )
        }

        static let menus = ["Owner", "Platform", "Order"].map { name in
            HTML.Site.Gallery.Filters.Menu(name, options: [.init("Any", to: "/packages", chosen: true), .init("Linux", to: "/packages?\(name)=linux")])
        }
    }

    extension `Gallery Tests`.Test.Unit {
        @Test
        func `A gallery of 774 entries sends 30 cards and a link to the next 30`() throws {
            let page = try `Gallery Tests`.gallery(from: 0)
            #expect(`Gallery Tests`.count("<li>", in: page) == 30)
            #expect(page.contains("<strong>card 29</strong>"))
            #expect(!page.contains("<strong>card 30</strong>"))
            #expect(page.contains(#"href="/packages?from=30""#))
            #expect(page.contains("data-site-more"))
            #expect(page.contains("site-next"))
            #expect(page.contains(">More</a>"))
            #expect(page.contains(#"data-site-gallery="packages""#))
            #expect(page.contains("<script>"))
        }

        @Test
        func `The address of More gives the next 30 without scripts`() throws {
            let page = try `Gallery Tests`.gallery(from: 30)
            #expect(`Gallery Tests`.count("<li>", in: page) == 30)
            #expect(page.contains("<strong>card 30</strong>"))
            #expect(page.contains("<strong>card 59</strong>"))
            #expect(!page.contains("<strong>card 29</strong>"))
            #expect(page.contains(#"href="/packages?from=60""#))
        }

        @Test
        func `A shelf has its title, its count, one line, its cards and a link to all of them`() throws {
            let shelf = try String(
                HTML.Site.Gallery.Shelf("Standards", count: 412, text: "One document each.", cards: Array(`Gallery Tests`.cards.prefix(8)), all: "/packages?kind=standard")
            )
            #expect(shelf.hasPrefix(#"<section class="site-shelf"><h2>Standards <span class="site-tally">412</span></h2>"#))
            #expect(shelf.contains("One document each."))
            #expect(`Gallery Tests`.count("<li>", in: shelf) == 8)
            #expect(shelf.contains(#"<a class="site-all" href="/packages?kind=standard">See all 412</a>"#))
            #expect(!shelf.contains("<script"))
        }

        @Test
        func `A row of seven chips and three menus holds every choice as a link or a summary`() throws {
            let row = try String(HTML.Site.Gallery.Filters(`Gallery Tests`.chips, menus: `Gallery Tests`.menus))
            #expect(row.hasPrefix(#"<div class="site-filters"><div class="site-strip"><nav class="site-chips" aria-label="Kinds">"#))
            #expect(`Gallery Tests`.count("<summary>", in: row) == 3)
            #expect(`Gallery Tests`.count("<a ", in: row) == 7 + 3 * 2)
            #expect(`Gallery Tests`.count(#"name="site-filters""#, in: row) == 3)
            #expect(`Gallery Tests`.count(#"aria-current="true""#, in: row) == 3)
            #expect(!row.contains("tabindex"))
            #expect(!row.contains("<script"))
        }

        @Test
        func `On a wide screen the row wraps, so no chip or menu waits behind a scroll`() {
            let sheet = W3C.CSS.Stylesheet.Formatter()(HTML.Site.Sheet.gallery)
            let wide = sheet.split(separator: "@media (min-width: 641px){", maxSplits: 1).dropFirst().first
            #expect(wide?.hasPrefix(".site-strip,.site-strip>.site-chips{flex-wrap:wrap}") == true)
        }

        @Test
        func `The row of a narrow screen scrolls sideways without wrapping, with the menus at its right end and their lists outside the scrolling`() {
            let sheet = W3C.CSS.Stylesheet.Formatter()(HTML.Site.Sheet.gallery)
            #expect(sheet.contains(".site-filters{position:relative;"))
            #expect(sheet.contains("overflow-x:auto"))
            #expect(sheet.contains(".site-strip>.site-chips{flex-wrap:nowrap;"))
            #expect(sheet.contains("margin-left:auto"))
            #expect(!sheet.contains(".site-strip{position"))
            #expect(!sheet.contains(".site-chooser{position"))
        }

        @Test
        func `A line of counts holds each number with its label`() throws {
            let counts = try String(HTML.Site.Gallery.Counts([.init("774", "packages"), .init("12", "forks")]))
            #expect(
                counts
                    == #"<dl class="site-counts"><div><dt>packages</dt><dd>774</dd></div><div><dt>forks</dt><dd>12</dd></div></dl>"#
            )
        }

        @Test
        func `A picture of code shows its lines, hidden from screen readers`() throws {
            let card = try `Gallery Tests`.card(.code(.init("import SQL")))
            #expect(card.contains(#"<pre class="site-frame" aria-hidden="true"><code>import SQL</code></pre>"#))
        }

        @Test
        func `A picture of a mark sets a small line above a large one`() throws {
            let card = try `Gallery Tests`.card(.mark(.init(above: "IETF RFC", "3339")))
            #expect(card.contains("site-frame"))
            #expect(card.contains("site-lettered"))
            #expect(card.contains(#"aria-hidden="true"><span class="site-above">IETF RFC</span><span class="site-below">3339</span></div>"#))
        }

        @Test
        func `A picture by address is an image without words of its own`() throws {
            let card = try `Gallery Tests`.card(.image("/pictures/sql.png"))
            #expect(card.contains("site-pictured"))
            #expect(card.contains(#"aria-hidden="true"><img src="/pictures/sql.png" alt loading="lazy"></div>"#))
        }

        @Test
        func `Each picture case is drawn in the theme's colors, which have a light and a dark value`() {
            let gallery = W3C.CSS.Stylesheet.Formatter()(HTML.Site.Sheet.gallery)
            for rule in [".site-frame{", ".site-frame.site-lettered{", ".site-above{", ".site-below{", ".site-frame.site-pictured{"] {
                #expect(gallery.contains(rule))
            }
            #expect(!gallery.replacing("rgba(0, 0, 0,", with: "").contains("rgb"))
            #expect(!gallery.contains("#"))
            let theme = HTML.Site.Sheet.text(.plain)
            #expect(theme.contains("prefers-color-scheme: dark"))
            for variable in ["--surface:", "--ink:", "--soft:"] {
                #expect(`Gallery Tests`.count(variable, in: theme) > 1)
            }
        }
    }

    extension `Gallery Tests`.Test.`Edge Case` {
        @Test
        func `An offset at or past the last card gives no card and no link`() throws {
            for offset in [774, Cardinal(UInt.max)] {
                let page = try `Gallery Tests`.gallery(from: offset)
                #expect(`Gallery Tests`.count("<li>", in: page) == 0)
                #expect(!page.contains("site-next"))
            }
        }

        @Test
        func `The last part of a gallery has no link, and a part past the end has no card`() throws {
            let last = try `Gallery Tests`.gallery(from: 750)
            #expect(`Gallery Tests`.count("<li>", in: last) == 24)
            #expect(!last.contains(#"class="site-next""#))
            let past = try `Gallery Tests`.gallery(from: 900)
            #expect(`Gallery Tests`.count("<li>", in: past) == 0)
        }

        @Test
        func `A picture of long code keeps its first three lines, highlighted or not`() throws {
            let plain = try `Gallery Tests`.card(.code(.init("a\nb\nc\nd")))
            #expect(plain.contains("<code>a\nb\nc</code>"))
            let lines = ["a", "b", "c", "d"].map { [Highlighting.Token(text: $0, role: .plain)] }
            let highlighted = try `Gallery Tests`.card(.code(.init("a\nb\nc\nd", lines: lines)))
            #expect(highlighted.contains("<code>a\nb\nc</code>"))
        }

        @Test
        func `A shelf without an address has no link, and draws at most 30 cards`() throws {
            let shelf = try String(HTML.Site.Gallery.Shelf("All", count: 774, text: "Every one.", cards: `Gallery Tests`.cards))
            #expect(`Gallery Tests`.count("<li>", in: shelf) == 30)
            #expect(!shelf.contains("site-all"))
        }

        @Test
        func `A row without menus draws only the chips`() throws {
            let row = try String(HTML.Site.Gallery.Filters(`Gallery Tests`.chips))
            #expect(!row.contains("site-choosers"))
        }
    }
#endif
