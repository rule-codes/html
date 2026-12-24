import Byte
import HTML
import Testing
import WHATWG_HTML

@Suite struct `Array where Element is Byte Tests` {
    @Test func `the byte array names the HTML namespace`() {
        #expect([Byte].html == HTML.self)
    }
}
