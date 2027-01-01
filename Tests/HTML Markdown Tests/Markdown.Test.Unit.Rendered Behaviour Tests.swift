#if Markdown
    import CommonMark
    import GitHub_GFM
    import HTML
    import HTML_Markdown
    import Renderer
    import Renderer_Document
    import Testing

    private struct Events: HTML.View {
        var body: Never { fatalError("rendering is performed by _render") }

        static func _render(
            _ view: borrowing Self,
            context: inout Renderer::Renderer.Document.Context
        ) {
            let style = Renderer::Renderer.Document.Style(font: .init())
            context.push.block(role: .section, style: style)
            context.push.inline(role: .strong, style: style)
            context.text("t")
            context.pop.inline()
            context.push.list(kind: .ordered, start: 2)
            context.push.item()
            context.push.link("/a")
            context.pop.link()
            context.pop.item()
            context.pop.list()
            context.break.line()
            context.break.thematic()
            context.break.page()
            context.image("/i.png", "i")
            context.push.attributes()
            context.set(attribute: "id", "x")
            context.add(class: "c")
            context.push.element(tagName: "p", display: .block, kind: .normal, whitespace: .collapsed)
            context.write(raw: [UInt8]("r".utf8).map { .init(bitPattern: $0) })
            context.pop.element(display: .block)
            context.pop.attributes()
            context.push.style()
            context.pop.style()
            context.pop.block()
        }
    }

    private struct Around: HTML.View {
        let element: Markdown.HTML.Render.Rendering.Action
        var body: Never { fatalError("rendering is performed by _render") }

        static func _render(_ view: borrowing Self, context: inout Renderer::Renderer.Document.Context) {
            context.splice([.text("a"), view.element, .text("b")])
            context.splice([])
        }
    }

    extension `Markdown Tests`.Test.Unit {
        @Suite
        struct `Rendered Behaviour` {
            static func html(
                _ markdown: String,
                rendering: Markdown.HTML.Render.Rendering = .default,
                previewOnly: Bool = false,
                configuration: Markdown.HTML.Render.Configuration = .default
            ) throws -> String {
                try String(
                    Markdown.HTML.Render(configuration: configuration, rendering: rendering, previewOnly: previewOnly) {
                        markdown
                    }
                )
            }

            static var emitting: Markdown.HTML.Render.Configuration {
                var configuration = Markdown.HTML.Render.Configuration.default
                configuration.directives = .init { _ in .rendered(HTML.Erased { Events() }) }
                return configuration
            }

            @Test
            func `a directive's view is written as when rendered directly`() throws {
                let direct = try String(Events())
                #expect(try Self.html("@Events {\n}", configuration: Self.emitting).contains(direct))
            }

            @Test
            func `a frame keeps every event around its placeholder`() throws {
                let frame = Markdown.HTML.Render.Rendering.Frame {
                    Events()
                    Markdown.HTML.Render.Rendering.Frame.Placeholder()
                    Events()
                }
                var rendering = Markdown.HTML.Render.Rendering.default
                rendering.paragraph = .init { input in frame.applying(children: input.children) }
                let direct = try String(Events())
                let written = try Self.html("x", rendering: rendering)
                #expect(written.contains("r</p>"))
                #expect(written.ranges(of: "<ol").count == direct.ranges(of: "<ol").count * 2)
            }

            @Test
            func `a frame puts attributes before its last element`() {
                let frame = Markdown.HTML.Render.Rendering.Frame {
                    WHATWG.HTML.ContentDivision.Element {
                        Markdown.HTML.Render.Rendering.Frame.Placeholder()
                    }
                }
                let attributes: [Markdown.HTML.Render.Rendering.Action] = [.class(add: "c")]
                let applied = frame.applying(children: [], attributes: attributes)
                #expect(applied.count == frame.prefix.count + attributes.count + frame.suffix.count)
            }

            @Test
            func `a frame holds its content once for each placeholder, and not at all without one`() {
                let content: [Markdown.HTML.Render.Rendering.Action] = [.text("x")]
                let attributes: [Markdown.HTML.Render.Rendering.Action] = [.class(add: "c")]
                let none = Markdown.HTML.Render.Rendering.Frame { HTML.Text("a") }
                #expect(none.applying(children: content) == [.text("a")])
                #expect(none.applying(children: content, attributes: attributes) == [.text("a")])
                #expect(none.prefix == [.text("a")] && none.suffix.isEmpty)
                let two = Markdown.HTML.Render.Rendering.Frame {
                    HTML.Text("a")
                    Markdown.HTML.Render.Rendering.Frame.Placeholder()
                    HTML.Text("b")
                    Markdown.HTML.Render.Rendering.Frame.Placeholder()
                    HTML.Text("c")
                }
                #expect(two.applying(children: content) == [.text("a"), .text("x"), .text("b"), .text("x"), .text("c")])
                #expect(
                    two.applying(children: content, attributes: attributes)
                        == [.text("a"), .class(add: "c"), .text("x"), .text("b"), .class(add: "c"), .text("x"), .text("c")]
                )
                #expect(two.prefix == [.text("a")] && two.suffix == [.text("c")])
                let element = Markdown.HTML.Render.Rendering.Action.push(.element(tagName: "b", isBlock: false, isVoid: false, isPreElement: false))
                let around = Markdown.HTML.Render.Rendering.Frame { Around(element: element) }
                #expect(around.applying(children: content, attributes: attributes) == [.text("a"), .class(add: "c"), element, .text("b"), .text("x")])
            }

            @Test
            func `a code block is written with its language and its marked lines`() throws {
                let marked = try Self.html("```swift:2\nlet a = 1 < 2\n```")
                #expect(marked.contains(#" data-line="2"><code class="language-swift">let a = 1 &lt; 2\#n</code></pre>"#))
                let plain = try Self.html("```\nplain\n```")
                #expect(plain.contains("><code>plain\n</code></pre>") && !plain.contains("data-line"))
            }

            @Test
            func `a table is written with its head, its rows and the alignment of each column`() throws {
                #expect(
                    try Self.html("| a | b | c | d |\n|:--|:-:|--:|---|\n| 1 | 2 | 3 | 4 |\n| 5 | 6 | 7 | 8 |").contains(
                        #"<table><thead><tr><th align="left">a</th><th align="center">b</th><th align="right">c</th><th>d</th></tr></thead>"#
                            + #"<tbody><tr><td align="left">1</td><td align="center">2</td><td align="right">3</td><td>4</td></tr>"#
                            + #"<tr><td align="left">5</td><td align="center">6</td><td align="right">7</td><td>8</td></tr></tbody></table>"#
                    )
                )
            }

            @Test
            func `what follows a table stands after it`() throws {
                #expect(try Self.html("| a |\n|---|\n| b |\n\nc").contains("<td>b</td></tr></tbody></table><p "))
                #expect(try Self.html("| a |\n|---|\n\nc").contains("<th>a</th></tr></thead></table><p "))
            }

            @Test
            func `a heading is written with an anchor before it and a link to it`() throws {
                let written = try Self.html("## Hello *big* world")
                #expect(written.contains(#" id="hello-big-world"></a><div "#))
                #expect(written.contains("<h2>Hello <em>big</em> world<a "))
                #expect(written.contains(##" href="#hello-big-world"><svg "##))
                #expect(written.contains("</svg></a></h2></div>"))
                #expect(written.ranges(of: "<a ").count == 2)
            }

            @Test
            func `the title of a heading holds its text without marks and with its lines as one`() {
                let sections = Markdown.HTML.Render.sections(in: "a *b* ~~c~~\nd\\\ne\n===\n\n@T(0:01)")
                #expect(sections.map(\.title) == ["a b c d e"])
                #expect(sections.map(\.id) == ["a-b-c-d-e"])
            }

            @Test
            func `a quote is written under its kind`() throws {
                #expect(try Self.html("> quote").contains(">Note</strong><p "))
                #expect(try Self.html("> quote").contains(">quote</p></div></blockquote>"))
                #expect(try Self.html("- a\n\n  > quote").contains(">Note</strong>"))
                #expect(try Self.html("> Tip: a hint").contains(">Tip</strong>"))
            }

            @Test
            func `a quote's renderer is told whether its kind is a diagnostic`() throws {
                var rendering = Markdown.HTML.Render.Rendering.default
                rendering.blockQuote = .init { input in [.text("\(input.kind) \(input.isDiagnostic);")] }
                #expect(try Self.html("> Error: a", rendering: rendering).contains("Error true;"))
                #expect(try Self.html("> Tip: a", rendering: rendering).contains("Tip false;"))
            }

            @Test
            func `a task is checked or not`() throws {
                let written = try Self.html("- [x] done\n- [ ] open")
                #expect(written.contains(#"<input checked disabled type="checkbox">done"#))
                #expect(written.contains(#"<input disabled type="checkbox">open"#))
            }

            @Test
            func `a comment is left out, an unknown directive leaves what it holds, and a time without a time is nothing`() throws {
                #expect(!(try Self.html("@Comment {\n  hidden\n}").contains("hidden")))
                #expect(try Self.html("@Unknown {\n  shown\n}").contains("shown"))
                #expect(try Self.html("@T\n") == Self.html(""))
                #expect(try Self.html("@Button {\n  go\n}").contains(" href><p "))
            }

            @Test
            func `a quote style names the kinds it knows, and gives the rest to the style it adds to`() {
                let style = Markdown.HTML.Render.Configuration.Style.Quote.default
                    .adding("Custom", backgroundColor: .background.warning, borderColor: .border.warning)
                func isSame(_ one: String, _ other: String) -> Bool {
                    style.style(one).backgroundColor == style.style(other).backgroundColor && style.style(one).borderColor == style.style(other).borderColor
                }
                #expect(isSame("Custom", "Warning") && isSame("Tip", "Announcement"))
                #expect(!isSame("Important", "Note") && !isSame("Important", "Tip") && !isSame("Important", "Warning"))
            }

            @Test
            func `a frame keeps the actions a view hands on`() {
                struct Handed: HTML.View {
                    var body: Never { fatalError("rendering is performed by _render") }
                    static func _render(_ view: borrowing Self, context: inout Renderer::Renderer.Document.Context) { context.splice([.text("s")]) }
                }
                #expect(Markdown.HTML.Render.Rendering.Frame { Handed() }.applying(children: []) == [.text("s")])
            }

            @Test
            func `a document's view writes what it knows of an extension`() throws {
                let document = GitHub.GFM.document("a ~~b~~\n\n| c |\n|---|\n| d |", parser: Markdown.HTML.Render.parser)
                #expect(try String(CommonMark.Document.View(document)) == "<p>a b</p>")
            }

            @Test(arguments: ["Error", "Expected Failure", "Failed", "Runtime Warning", "Warning"])
            func `a diagnostic quote keeps its message`(kind: String) throws {
                let written = try Self.html("> \(kind): the message")
                #expect(written.contains("the message"))
                #expect(written.contains("<svg"))
            }

            @Test
            func `an inline diagnostic titles itself with its message`() throws {
                let written = try String(Markdown.HTML.Render.Diagnostic.Inline(level: .error, message: "broken"))
                #expect(written.contains("title=\"broken\""))
                #expect(written.contains("<svg"))
            }

            @Test
            func `the default icons draw a picture for each kind`() throws {
                let icons = Markdown.HTML.Render.Configuration.Style.Icons.default
                #expect(try String(icons.link()).contains("<svg"))
                for kind in [Markdown.HTML.Render.Diagnostic.Icon.Kind.error, .failure, .warning] {
                    #expect(try String(icons.diagnostic(kind)).contains("<svg"))
                }
            }

            @Test
            func `paragraphs and sections are joined by a blank line`() {
                #expect(Markdown.HTML.Render.Builder.join(paragraphs: ["a", "", "b"]) == "a\n\nb")
                #expect(Markdown.HTML.Render.Builder.join(sections: ["a", "b", "", "c"]) == "a\nb\n\nc")
            }

            @Test
            func `a hard line break writes a break element`() throws {
                #expect(try Self.html("a  \nb").contains("<br>"))
            }

            @Test
            func `directive arguments are read by name`() throws {
                let written = try Self.html("@Video(source: \"a.mp4\", poster: \"p.png\", loop: true) {\n}")
                #expect(written.contains("src=\"a.mp4\""))
                #expect(written.contains("poster=\"p.png\""))
            }

            @Test
            func `a button directive links to its argument`() throws {
                let written = try Self.html("@Button(/go) {\nGo\n}")
                #expect(written.contains("href=\"/go\""))
            }

            @Test
            func `a timestamp names its speaker and time`() throws {
                let written = try Self.html("## Heading\n\n@T(1:02:03, Ada)")
                #expect(written.contains("Ada"))
                #expect(written.contains("1:02:03"))
            }

            @Test
            func `a heading's plain text takes image descriptions`() throws {
                let written = try Self.html("## a ![picture](/p.png) b\\\nc")
                #expect(written.contains("alt=\"picture\""))
            }

            @Test
            func `an image without a source is left out and a bare link points nowhere`() throws {
                #expect(try !Self.html("![alt]()").contains("<img"))
                #expect(try Self.html("[text]()").contains("href=\"#\""))
            }

            @Test
            func `a document view renders each kind of element`() throws {
                let document = GitHub.GFM.document(
                    """
                    # one
                    ## two
                    ### three
                    #### four
                    ##### five
                    ###### six

                    paragraph *em* **strong** [link](/l "t") ![image](/i.png "t") `code`\\
                    next

                    > quote

                    - item

                    1. item

                    ```swift
                    let a = 1
                    ```

                    ---

                    <b>raw</b>
                    """,
                    parser: Markdown.HTML.Render.parser
                )
                let written = try String(CommonMark.Document.View(document, trust: .trusted))
                for tag in ["h1", "h2", "h3", "h4", "h5", "h6", "p", "em", "strong", "a", "blockquote", "ul", "ol", "li", "pre", "code"] {
                    #expect(written.contains("</\(tag)>"))
                }
                for tag in ["<hr", "<br", "<img", "<b>"] {
                    #expect(written.contains(tag))
                }
            }

            @Test
            func `a preview stops after its second section`() throws {
                let written = try Self.html(
                    "## a\n\n@T(1:00)\n\n## b\n\n@T(2:00)\n\nafter",
                    previewOnly: true
                )
                #expect(written.contains("mask-image") || written.contains("linear-gradient"))
                #expect(!written.contains("after"))
            }

            @Test
            func `raw HTML is written as text and code keeps its highlighted lines apart`() throws {
                #expect(try !Self.html("<div>raw</div>").contains("<div>raw</div>"))
                #expect(try !Self.html("```swift:2\nlet a = 1\n```").contains("swift:2"))
            }

            @Test
            func `images without descriptions and targets that are no address still render`() throws {
                #expect(try Self.html("## ![](/p.png) t").contains("<img"))
                #expect(try Self.html("[x](<a b>) ![](<c d>)").contains("x"))
            }

            @Test
            func `a directive argument name is trimmed`() throws {
                #expect(try Self.html("@Video( source : \"a.mp4\") {\n}").contains("src=\"a.mp4\""))
            }

            @Test
            func `a frame without an element puts attributes last in its prefix`() {
                let frame = Markdown.HTML.Render.Rendering.Frame {
                    Markdown.HTML.Render.Rendering.Frame.Placeholder()
                }
                #expect(frame.applying(children: [], attributes: [.class(add: "c")]).count == 1)
            }

            @Test
            func `sections are found in a document of every kind of element`() {
                let sections = Markdown.HTML.Render.sections(
                    in: """
                        ## first

                        text ~~struck~~ ![i](/i.png)\\
                        next

                        > quote

                        - [x] task

                        | a |
                        |---|
                        | b |

                        ```
                        code
                        ```

                        ---

                        @T(0:05)

                        ## second

                        @T(1:00)
                        """
                )
                #expect(sections.map(\.title) == ["first", "second"])
            }
        }
    }
#endif
