#if Markdown
    import Apple
    import Apple_DocC
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    public import CommonMark
    import GitHub_GFM
    public import WHATWG_HTML_Render
    import Layout
    import Renderer
    import Renderer_Document

    extension Markdown.HTML {
        public struct Render: WHATWG_HTML_Render::WHATWG.HTML.View {
            let markdownString: String
            let configuration: Configuration
            let rendering: Rendering
            let previewOnly: Bool

            public init(
                configuration: Configuration = .default,
                rendering: Rendering = .default,
                previewOnly: Bool = false,
                @Markdown.HTML.Render.Builder _ markdown: () -> String
            ) {
                self.configuration = configuration
                self.rendering = rendering
                self.previewOnly = previewOnly
                self.markdownString = markdown()
            }
        }
    }

    extension Markdown.HTML.Render {
        public var body: Never { fatalError("rendering is performed by _render") }

        private static let outerFrame = Rendering.Frame {
            WHATWG.HTML.ContentDivision.Element {
                CSS::CSS.Layout.vertical(spacing: .rem(0.5)) {
                    Rendering.Frame.Placeholder()
                }
            }
            .css
            .display(.block)
        }

        private static let outerFramePreview = Rendering.Frame {
            WHATWG.HTML.ContentDivision.Element {
                CSS::CSS.Layout.vertical(spacing: .rem(0.5)) {
                    Rendering.Frame.Placeholder()
                }
                .css
                .inlineStyle(
                    "mask-image",
                    "linear-gradient(to bottom,black 50%,transparent 100%)"
                )
            }
            .css
            .display(.block)
        }

        public static func _render(
            _ view: borrowing Self,
            context: inout Renderer::Renderer.Document.Context
        ) {
            let document = GitHub.GFM.document(view.markdownString, parser: Markdown.HTML.Render.parser)

            var converter = Rendering.Converter(
                configuration: view.configuration,
                rendering: view.rendering,
                previewOnly: view.previewOnly
            )
            let contentActions = converter.render(document)

            let frame = view.previewOnly ? Self.outerFramePreview : Self.outerFrame
            context.interpret(markdown: frame.applying(children: contentActions))
        }
    }

    extension Markdown.HTML.Render {
        public static let parser: CommonMark.Parser = {
            var parser = CommonMark.Parser(punctuation: .smart)
            parser.starts = Apple.DocC.starts + GitHub.GFM.starts
            parser.delimiters = GitHub.GFM.delimiters
            return parser
        }()
    }

    extension Markdown.HTML.Render {
        public static func sections(
            in markdown: String,
            configuration: Configuration = .default
        ) -> [Section] {
            var converter = Rendering.Converter(
                configuration: configuration,
                rendering: .discarding,
                previewOnly: false
            )
            converter.keepsActions = false
            _ = converter.render(GitHub.GFM.document(markdown, parser: Markdown.HTML.Render.parser))
            return converter.sections
        }
    }

    extension Markdown.HTML.Render: Swift.Sendable {}
#endif
