#if Markdown
    import CSS_Theming
    import HTML
    import HTML_CSS
    import Ownership
    import Product_Macro
    public import Renderer
    public import Renderer_Document

    extension Markdown.HTML.Render {

        @Memberwise
        public struct Rendering: Sendable {
            public var heading: Heading = .default
            public var paragraph: Paragraph = .default
            public var codeBlock: Code.Block = .default
            public var blockQuote: Quote = .default
            public var emphasis: Emphasis = .default
            public var strong: Strong = .default
            public var strikethrough: Strikethrough = .default
            public var inlineCode: Code.Inline = .default
            public var link: Link = .default
            public var image: Image = .default
            public var list: List = .default
            public var table: Table = .default
            public var task: Task = .default
            public var text: Text = .default
            public var `break`: Break = .default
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

        static func capture<V: HTML.View>(
            @HTML.Builder _ content: () -> V
        ) -> [Action] {
            let buffer = Ownership.Mutable<[Renderer::Renderer.Document.Action]>([])
            var ctx = Renderer::Renderer.Document.Context.capturing(into: buffer)
            ctx.render(content())
            return buffer.value
        }
    }
#endif
