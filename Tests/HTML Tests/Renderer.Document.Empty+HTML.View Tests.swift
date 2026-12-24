import HTML
import HTML_Test_Support
import Testing
import WHATWG_HTML

@Suite struct `Renderer.Document.Empty+HTML.View Tests` {
    @Test func `the empty view writes nothing, also with attributes`() throws {
        let html = try String(HTML.Empty().attribute("class", "c"))
        #expect(html.isEmpty)
    }

    @Test func `an element of empty content writes both tags`() throws {
        let html = try String(
            tag("div") {
                tag("span") { HTML.Empty() }
            }
        )
        #expect(html == "<div><span></span></div>")
    }
}
