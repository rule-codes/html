import HTML
import HTML_Test_Support
import Testing
import WHATWG_HTML

@Suite struct `HTML.Erased Tests` {
    @Test func `erased text renders as the text`() throws {
        let html = try String(HTML.Erased(HTML.Text("Hello")))
        #expect(html == "Hello")
    }

    @Test func `an erased element keeps its attributes and content`() throws {
        let html = try String(HTML.Erased(tag("a") { "Link" }.attribute("href", "/page")))
        #expect(html == #"<a href="/page">Link</a>"#)
    }

    @Test func `an erased empty view writes nothing`() throws {
        let html = try String(HTML.Erased(HTML.Empty()))
        #expect(html.isEmpty)
    }

    @Test func `the closure form erases what the closure builds`() throws {
        let html = try String(HTML.Erased { tag("span") { "From closure" } })
        #expect(html == "<span>From closure</span>")
    }

    @Test func `an erased view can be erased again`() throws {
        let html = try String(HTML.Erased(HTML.Erased(tag("p") { "x" })))
        #expect(html == "<p>x</p>")
    }

    @Test func `erased views of different types stand in one list`() throws {
        let views: [HTML.Erased] = [.init(HTML.Text("Text")), .init(tag("div") { "Div" }), .init(tag("span") { "Span" })]
        let html = try String(
            HTML.Group {
                for view in views { view }
            }
        )
        #expect(html == "Text<div>Div</div><span>Span</span>")
    }
}
