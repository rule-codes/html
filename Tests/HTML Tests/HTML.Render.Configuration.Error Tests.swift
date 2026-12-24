import HTML
import Testing
import WHATWG_HTML

@Suite struct `HTML.Render.Configuration.Error Tests` {
    @Test(arguments: ["", "Failed", "two\nlines", "<html> & \"quotes\" 日本語 🚫"]) func `an error keeps its message unchanged`(message: String) {
        let error = HTML.Render.Configuration.Error(message: message)
        #expect(error.message == message)
    }

    @Test func `an error is thrown and caught with its type`() {
        do throws(HTML.Render.Configuration.Error) {
            throw HTML.Render.Configuration.Error(message: "Test")
        } catch {
            #expect(error.message == "Test")
        }
    }
}
