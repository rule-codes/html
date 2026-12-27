import Byte
import Dictionary_Ordered
import HTML
import Renderer_Document
import Testing
import WHATWG_HTML

@Suite struct `HTML.Context Tests` {
    @Test func `text is escaped, quotes kept`() {
        var context = HTML.Context(.default)
        context.text("a < b & \"c\"")
        let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
        #expect(html == #"a &lt; b &amp; "c""#)
    }

    @Test func `a line, rule or page break writes its tag`() {
        var context = HTML.Context(.default)
        context.break(.line)
        context.break(.thematic)
        context.break(.page)
        let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
        #expect(html == #"<br><hr><div style="page-break-after:always"></div>"#)
    }

    @Test func `an image escapes its source and text`() {
        var context = HTML.Context(.default)
        context.image(source: "a.png?x=1&y=2", alt: "\"q\"")
        let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
        #expect(html == #"<img src="a.png?x=1&amp;y=2" alt="&quot;q&quot;">"#)
    }

    @Test func `raw bytes are written as they are`() {
        var context = HTML.Context(.default)
        context.write(raw: [Byte](utf8: "<b>"))
        let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
        #expect(html == "<b>")
    }

    @Test func `a class value set later is written before the ones present`() {
        var context = HTML.Context(.default)
        context.set(attribute: "class", "a")
        context.set(attribute: "class", "b")
        context.set(attribute: "id", "one")
        context.set(attribute: "id", "two")
        context.set(attribute: "title", nil)
        #expect(context.attributes["class"] == "b a")
        #expect(context.attributes["id"] == "two")
        #expect(context.attributes["title"] == nil)
    }

    @Test func `an empty class value leaves the ones present`() {
        var context = HTML.Context(.default)
        context.set(attribute: "class", "a")
        context.set(attribute: "class", "")
        #expect(context.attributes["class"] == "a")
    }

    @Test func `a pop with nothing pushed changes nothing`() {
        var context = HTML.Context(.default)
        context.set(attribute: "id", "a")
        HTML.Context._popAttributes(&context)
        #expect(context.attributes["id"] == "a")
    }

    @Test func `no raw bytes write nothing after a block`() {
        var context = HTML.Context(.pretty)
        context.open(tagName: "p", display: .block)
        context.close()
        let before = context.bytes
        context.write(raw: [])
        #expect(context.bytes == before)
    }

    @Test func `an attribute set inside an element ends with it`() {
        var context = HTML.Context(.default)
        context.open(tagName: "p", display: .block)
        context.set(attribute: "title", "a")
        context.close()
        context.open(tagName: "b", display: .inline)
        context.close()
        let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
        #expect(html == "<p></p><b></b>")
    }

    @Test func `a link after a block starts a line, and keeps outer attributes to itself`() {
        var context = HTML.Context(.pretty)
        context.open(tagName: "p", display: .block)
        context.close()
        context.set(attribute: "id", "x")
        HTML.Context._pushLink(&context, destination: "/a")
        HTML.Context._pushInline(&context, role: .strong, style: .empty)
        HTML.Context._popInline(&context)
        HTML.Context._popLink(&context)
        let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
        #expect(html == "<p></p>\n<a href=\"/a\"><strong></strong></a>")
    }

    @Test func `a page gives its styles to the context it is written into`() {
        var context = HTML.Context(.default)
        let page = HTML.Document { tag("p").inline(style: "color", "red") }
        type(of: page)._renderHTMLDocument(page, context: &context)
        #expect(context.styles.count == 1)
    }

    @Test func `a class value without a repeated name is left as it is written`() {
        var context = HTML.Context(.default)
        context.set(attribute: "class", "a  b")
        #expect(context.attributes["class"] == "a  b")
        context.set(attribute: "id", "x")
        HTML.Context._popInline(&context)
        #expect(context.attributes["id"] == "x")
        #expect(context.bytes.isEmpty)
    }

    @Test func `an added class follows the ones present`() {
        var context = HTML.Context(.default)
        context.add(class: "a")
        context.add(class: "b")
        #expect(context.attributes["class"] == "a b")
    }

    @Test func `the same style is registered once under one class name`() {
        var context = HTML.Context(.default)
        let first = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: nil)
        let again = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: nil)
        let other = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: ":hover")
        #expect([first, again, other] == ["color-0", "color-0", "color-1"])
        #expect(context.styles.count == 2)
    }

    @Test func `the stylesheet lists plain rules before at-rules`() {
        var context = HTML.Context(.default)
        _ = context.register(style: "color:blue", atRule: "@media print", selector: nil, pseudo: nil)
        _ = context.register(style: "color:red", atRule: nil, selector: "nav", pseudo: ":hover")
        let sheet: String = context.stylesheet
        let bytes: ContiguousArray<Byte> = context.stylesheet(baseIndentation: [])
        #expect(sheet == "nav .color-1:hover{color:red}@media print{.color-0{color:blue}}")
        #expect(bytes.count == sheet.utf8.count)
    }

    @Test func `a new context holds nothing`() {
        let context = HTML.Context(.pretty)
        #expect(context.attributes.isEmpty)
        #expect(context.styles.isEmpty)
        #expect(context.currentIndentation.isEmpty)
        #expect(context.configuration.newline == HTML.Render.Configuration.pretty.newline)
        #expect(context.stylesheet.isEmpty)
    }

    @Test func `at-rule groups keep the order of their first registration`() {
        var context = HTML.Context(.default)
        for atRule in [nil, "@media (prefers-color-scheme: dark)", "@media (min-width: 832px)", "@media (max-width: 831px)", "@media print"] {
            _ = context.register(style: "color:red", atRule: atRule, selector: nil, pseudo: nil)
        }
        let sheet: String = context.stylesheet
        #expect(
            sheet
                == ".color-0{color:red}@media (prefers-color-scheme: dark){.color-1{color:red}}@media (min-width: 832px){.color-2{color:red}}@media (max-width: 831px){.color-3{color:red}}@media print{.color-4{color:red}}"
        )
    }

    @Test func `a forced configuration marks each declaration important`() {
        var context = HTML.Context(.email)
        _ = context.register(HTML.Style.Rule(declaration: "color:blue"))
        let sheet: String = context.stylesheet
        #expect(
            sheet == """

                .color-0{color:blue !important}
                """
        )
    }

    @Test func `a style registered in one context is in no other`() {
        var context = HTML.Context()
        _ = context.register(HTML.Style.Rule(declaration: "color:red"))
        #expect(!context.styles.isEmpty)
        #expect(HTML.Context().styles.isEmpty)
    }

    @Test func `the stylesheet is the same on every render`() {
        func render() -> String {
            var context = HTML.Context(.default)
            _ = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: nil)
            _ = context.register(style: "color:blue", atRule: "@media only screen and (min-width: 600px)", selector: nil, pseudo: nil)
            _ = context.register(style: "color:green", atRule: "@media only screen and (min-width: 1200px)", selector: nil, pseudo: nil)
            _ = context.register(style: "color:red", atRule: "@media print", selector: nil, pseudo: nil)
            return context.stylesheet
        }

        let distinct = Swift.Set((0..<200).map { _ in render() })
        #expect(distinct.count == 1)
    }
}

extension `HTML.Context Tests` {
    private func pretty(@HTML.Builder _ content: () -> some HTML.View) throws -> String {
        try { () throws(HTML.Render.Configuration.Error) in try String(content(), configuration: .pretty) }()
    }

    @Test func `a block that holds only text closes on its own line's end`() throws {
        #expect(try pretty { tag("p") { "Hello" } } == "<p>Hello</p>")
        #expect(try pretty { tag("p") {} } == "<p></p>")
        #expect(try pretty { tag("title") { "Page" } } == "<title>Page</title>")
    }

    @Test func `a block that holds a block closes on a line of its own`() throws {
        let html = try pretty {
            tag("div") {
                tag("p") { "a" }
                tag("p") { "b" }
            }
        }
        #expect(
            html == """
                <div>
                  <p>a</p>
                  <p>b</p>
                </div>
                """
        )
    }

    @Test func `text and inline elements after a block start a line, and stay together on it`() throws {
        let html = try pretty {
            tag("div") {
                tag("p") { "a" }
                tag("b") { "bold" }
                tag("i") { "italic" }
                " text"
            }
        }
        #expect(
            html == """
                <div>
                  <p>a</p>
                  <b>bold</b><i>italic</i> text
                </div>
                """
        )
    }

    @Test func `an inline element that holds a block passes its lines to the block around it`() throws {
        let html = try pretty { tag("div") { tag("a") { tag("p") { "a" } } } }
        #expect(
            html == """
                <div><a>
                  <p>a</p></a>
                </div>
                """
        )
    }

    @Test func `no whitespace is added inside preformatted text`() throws {
        let html = try pretty {
            tag("div") {
                tag("pre") {
                    "a\n  b"
                    tag("div") { "c" }
                    "d"
                }
            }
        }
        #expect(
            html == """
                <div>
                  <pre>a
                  b<div>c</div>d</pre>
                </div>
                """
        )
    }

    @Test func `an apostrophe in a quoted attribute value stays as it is`() throws {
        #expect(try String(tag("p") { "it's" }.attribute("title", "it's \"5 < 6\"")) == #"<p title="it's &quot;5 &lt; 6&quot;">it's</p>"#)
    }

    @Test func `an element is opened and closed by name, with the attributes set before it`() {
        var context = HTML.Context(.pretty)
        context.set(attribute: "id", "a")
        context.open(tagName: "div", display: .block)
        context.open(tagName: "hr", display: .block, kind: .void)
        context.close()
        context.open(tagName: "pre", display: .block, whitespace: .preserved)
        context.open(tagName: "b", display: .inline)
        context.text("x\n")
        context.close()
        context.close()
        context.close()
        context.close()
        #expect(
            String(decoding: context.bytes, as: UTF8.self) == """
                <div id="a">
                  <hr>
                  <pre><b>x
                </b></pre>
                </div>
                """
        )
    }
}
