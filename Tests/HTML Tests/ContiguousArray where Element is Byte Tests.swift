import Byte
import HTML
import Testing
import WHATWG_HTML

@Suite struct `ContiguousArray where Element is Byte Tests` {
    @Test func `the byte array names the HTML namespace`() {
        #expect(ContiguousArray<Byte>.html == HTML.self)
    }
}
