import HTML
import Testing
import WHATWG_HTML

@Suite struct `String Tests` {
    @Test func `an at-rule becomes its text`() {
        let text = String(HTML.Style.Rule.At(rawValue: "@media print"))
        #expect(text == "@media print")
    }

    @Test func `a pseudo-class becomes its text`() {
        let text = String(HTML.Pseudo.hover)
        #expect(text == ":hover")
    }

    @Test func `a selector becomes its text`() {
        let text = String(HTML.Selector(rawValue: "nav a"))
        #expect(text == "nav a")
    }
}
