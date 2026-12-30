import HTML
import IETF_RFC_2045
import IETF_RFC_5646
import IETF_RFC_6531
import ISO_8601_1
import Testing
import WHATWG_HTML

@Suite struct `Content Model Tests` {
    @available(*, deprecated)
    @Test func `the content model answers what an element may hold`() throws {
        #expect(WHATWG.HTML.Content.isTransparent("a"))
        #expect(!WHATWG.HTML.Content.isTransparent("p"))
        #expect(!(.nothing as WHATWG.HTML.Content.Model).allows(category: .flow))
        #expect(!(.nothing as WHATWG.HTML.Content.Model).allowsText)
        #expect(!(.text as WHATWG.HTML.Content.Model).allows(category: .flow))
        #expect((.text as WHATWG.HTML.Content.Model).allowsText)
        #expect((.flow as WHATWG.HTML.Content.Model).allows(category: .flow))
        #expect((.flow as WHATWG.HTML.Content.Model).allowsText)
        #expect((.transparent as WHATWG.HTML.Content.Model).allows(category: .flow))
        #expect((.transparent as WHATWG.HTML.Content.Model).allowsText)
        #expect(!([.metadata] as WHATWG.HTML.Content.Model).allows(category: .flow))
        #expect(!([.metadata] as WHATWG.HTML.Content.Model).allowsText)
    }

    @Test func `an element that holds nothing in the standard is still written with its end tag`() throws {
        #expect(try String(HTML.Tag.Element(for: WHATWG.HTML.InlineFrame.Element.self) { "a" }) == "<iframe>a</iframe>")
        #expect(try String(HTML.Tag.Element(tag: "template") { "a" }) == "<template>a</template>")
    }
}
