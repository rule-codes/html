#if DOM
    @testable import HTML_DOM
    import Testing

    @Suite struct `Array+Ordinal Tests` {
        @Test func `a position inside an array gives its element and one past the end gives none`() {
            let letters = ["a", "b"]
            #expect(letters[at: 0] == "a")
            #expect(letters[at: 1] == "b")
            #expect(letters[at: 2] == nil)
            #expect(letters[at: 18_446_744_073_709_551_615] == nil)
        }
    }
#endif
