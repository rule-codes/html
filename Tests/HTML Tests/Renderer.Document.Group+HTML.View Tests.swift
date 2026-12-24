import HTML
import HTML_Test_Support
import Testing
import WHATWG_HTML

@Suite struct `Renderer.Document.Group+HTML.View Tests` {
    @Test func `a group writes its content with nothing around it`() throws {
        let html = try String(
            tag("div") {
                HTML.Group {
                    HTML.Group { tag("p") { "1" } }
                    tag("p") { "2" }
                }
            }
        )
        #expect(html == "<div><p>1</p><p>2</p></div>")
    }

    @Test func `an empty group writes nothing`() throws {
        let html = try String(HTML.Group { HTML.Empty() })
        #expect(html.isEmpty)
    }
}
