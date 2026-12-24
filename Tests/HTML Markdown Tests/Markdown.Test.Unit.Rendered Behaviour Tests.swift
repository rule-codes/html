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
                let written = try String(CommonMark.Document.View(document))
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
            func `raw blocks pass through and code keeps its highlighted lines apart`() throws {
                #expect(try Self.html("<div>raw</div>").contains("<div>raw</div>"))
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
