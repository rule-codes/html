import HTML
import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ThematicBreak.Element+HTML.View Tests` {
    @Test func `the hr element is one tag without content`() throws {
        let html = try String(WHATWG.HTML.ThematicBreak.Element())
        #expect(html == "<hr>")
    }
}
