#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render
    import Ownership
    public import Renderer
    public import Renderer_Document

    extension Markdown.HTML.Render {

        public struct Rendering: Sendable {
            public var heading: Heading
            public var paragraph: Paragraph
            public var codeBlock: Code.Block
            public var blockQuote: Quote
            public var emphasis: Emphasis
            public var strong: Strong
            public var strikethrough: Strikethrough
            public var inlineCode: Code.Inline
            public var link: Link
            public var image: Image
            public var list: List
            public var table: Table
            public var task: Task
            public var text: Text
            public var `break`: Break

            public init(
                heading: Heading = .default,
                paragraph: Paragraph = .default,
                codeBlock: Code.Block = .default,
                blockQuote: Quote = .default,
                emphasis: Emphasis = .default,
                strong: Strong = .default,
                strikethrough: Strikethrough = .default,
                inlineCode: Code.Inline = .default,
                link: Link = .default,
                image: Image = .default,
                list: List = .default,
                table: Table = .default,
                task: Task = .default,
                text: Text = .default,
                break: Break = .default
            ) {
                self.heading = heading
                self.paragraph = paragraph
                self.codeBlock = codeBlock
                self.blockQuote = blockQuote
                self.emphasis = emphasis
                self.strong = strong
                self.strikethrough = strikethrough
                self.inlineCode = inlineCode
                self.link = link
                self.image = image
                self.list = list
                self.table = table
                self.task = task
                self.text = text
                self.break = `break`
            }
        }
    }

    extension Markdown.HTML.Render.Rendering {

        public typealias Action = Renderer::Renderer.Document.Action

        public static var `default`: Self { .init() }

        static var discarding: Self {
            .init(
                heading: .init { _ in [] },
                paragraph: .init { _ in [] },
                codeBlock: .init { _ in [] },
                blockQuote: .init { _ in [] },
                emphasis: .init { _ in [] },
                strong: .init { _ in [] },
                strikethrough: .init { _ in [] },
                inlineCode: .init { _ in [] },
                link: .init { _ in [] },
                image: .init { _ in [] },
                list: .init(item: .init { _ in [] }) { _ in [] },
                table: .init { _ in [] },
                task: .init { _ in [] },
                text: .init { _ in [] },
                break: .init(line: .init { [] }, thematic: .init { [] })
            )
        }
    }

    extension Markdown.HTML.Render.Rendering {

        static func capture<V: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> V
        ) -> [Action] {
            let buffer = Ownership.Mutable<[Renderer::Renderer.Document.Action]>([])
            var ctx = Renderer::Renderer.Document.Context.capturing(into: buffer)
            ctx.render(content())
            return buffer.value
        }
    }
#endif
