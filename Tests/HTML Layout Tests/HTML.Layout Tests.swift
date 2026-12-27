#if Layout
    import CSS
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout
    import Testing
    import W3C_CSS
    import W3C_CSS_Values

    enum `HTML.Layout Tests` {}

    extension `HTML.Layout Tests` {

        @Suite
        struct Stack {
            private static func css(_ document: sending some HTML.View) throws -> String {
                String(try String(HTML.Document { document }).filter { $0 != " " })
            }

            @Test
            func `a horizontal stack renders a row flex container with the default gap`() throws {
                let css = try Self.css(HTML.Layout.horizontal { HTML.Text("a") })
                #expect(css.contains("flex-direction:row"), "\(css)")
                #expect(css.contains("column-gap:1rem"), "\(css)")
                #expect(css.contains("display:flex"), "\(css)")
                #expect(css.contains("align-items:stretch"), "\(css)")
            }

            @Test
            func `a vertical stack renders a column flex container`() throws {
                let css = try Self.css(
                    HTML.Layout.vertical(alignment: .center) { HTML.Text("a") }
                )
                #expect(css.contains("flex-direction:column"), "\(css)")
                #expect(css.contains("align-items:center"), "\(css)")
            }

            @Test
            func `a stack aligned to its leading or trailing edge says so`() throws {
                let leading = try Self.css(HTML.Layout.vertical(alignment: .leading) { HTML.Text("a") })
                let trailing = try Self.css(HTML.Layout.vertical(alignment: .trailing) { HTML.Text("a") })
                #expect(leading.contains("align-items:flex-start"), "\(leading)")
                #expect(trailing.contains("align-items:flex-end"), "\(trailing)")
            }

            @Test
            func `a zero spacing renders a zero gap`() throws {
                let css = try Self.css(HTML.Layout.horizontal(spacing: 0) { HTML.Text("a") })
                #expect(css.contains("column-gap:0"), "\(css)")
                #expect(!css.contains("column-gap:1rem"), "\(css)")
            }
        }

        @Suite
        struct Grid {
            private static func css(_ document: sending some HTML.View) throws -> String {
                String(try String(HTML.Document { document }).filter { $0 != " " })
            }

            @Test
            func `a lazy grid renders its column template`() throws {
                let css = try Self.css(
                    HTML.Layout.grid(columns: .count(3)) { HTML.Text("a") }
                )
                #expect(css.contains("display:grid"), "\(css)")
                #expect(css.contains("grid-template-columns:repeat(3,minmax(0,1fr))"), "\(css)")
            }

            @Test
            func `a lazy grid fills or fits as many columns as its width allows`() throws {
                let fill = try Self.css(HTML.Layout.grid(columns: .autoFill(minWidth: .rem(12))) { HTML.Text("a") })
                let fit = try Self.css(HTML.Layout.grid(columns: .autoFit(minWidth: .rem(12))) { HTML.Text("a") })
                #expect(fill.contains("grid-template-columns:repeat(auto-fill,minmax(12rem,1fr))"), "\(fill)")
                #expect(fit.contains("grid-template-columns:repeat(auto-fit,minmax(12rem,1fr))"), "\(fit)")
            }

            @Test
            func `a lazy grid renders its fractions`() throws {
                let css = try Self.css(
                    HTML.Layout.grid(columns: .fractions([.rem(2), .rem(3)])) { HTML.Text("a") }
                )
                #expect(css.contains("grid-template-columns:minmax(0,2rem)minmax(0,3rem)"), "\(css)")
            }
        }
    }
#endif
