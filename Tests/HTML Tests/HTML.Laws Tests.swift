import HTML
import HTML_Test_Support
import Testing

private struct Bare: HTML.Document.`Protocol` {
    var head: some HTML.View {
        tag("title") { "An invented title" }
    }

    var body: some HTML.View {
        tag("main") { "An invented text" }
    }
}

@Suite struct `HTML.Laws Tests` {
    @Test func `a view renders the same each time`() throws {
        #expect(try HTML.Laws.repeats(tag("div") { "text" }.inline(style: "color", "red")))
    }

    @Test func `a document is written with its doctype, its head and then its body`() throws {
        #expect(try HTML.Laws.ordered(HTML.Document { tag("div") { "BODY" } }))
        #expect(try HTML.Laws.ordered(Bare()))
    }
}
