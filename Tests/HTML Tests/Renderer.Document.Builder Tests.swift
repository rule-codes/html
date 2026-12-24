import HTML
import Renderer_Document
import Testing

@Suite struct `Renderer.Document.Builder Tests` {
    @Test func `an empty block builds a view that writes nothing`() throws {
        let empty = Renderer.Document.Builder.buildBlock()
        let html = try String(empty)
        #expect(html.isEmpty)
    }
}
