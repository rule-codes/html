#if CSS
    import HTML_CSS
    import Testing

    @Suite
    struct `HTML.Style.Named Tests` {
        @Test
        func `a named style carries its own name, not one of its type`() {
            #expect(HTML.Style.Named.property.isEmpty)
            #expect(HTML.Style.Named("gap", "16px").declaration.description == "gap:16px")
        }
    }
#endif
