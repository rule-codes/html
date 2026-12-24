import HTML
import Testing
import WHATWG_HTML

@Suite struct `HTML.Doctype Tests` {
    @Test func `the doctype stands alone as the HTML5 doctype`() throws {
        let html = try String(HTML.Doctype())
        #expect(html == "<!doctype html>")
    }

    @Test func `each doctype is written`() throws {
        let html = try String(
            HTML.Group {
                HTML.Doctype()
                HTML.Doctype()
            }
        )
        #expect(html == "<!doctype html><!doctype html>")
    }
}
