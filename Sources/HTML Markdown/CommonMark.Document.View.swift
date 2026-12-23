#if Markdown
    public import CommonMark
    public import WHATWG_HTML_Render

    extension CommonMark.Document {
        public struct View: WHATWG_HTML_Render::WHATWG.HTML.View, Sendable {
            public let document: CommonMark.Document
        }
    }

    extension CommonMark.Document.View {
        public init(_ document: CommonMark.Document) {
            self.document = document
        }

        public var body: [WHATWG.HTML.Erased] {
            return Self.views(CommonMark.HTML.Fragment(CommonMark.HTML.nodes(document)))
        }
    }

    extension CommonMark.Document.View {
        static func views(_ fragment: CommonMark.HTML.Fragment) -> [WHATWG.HTML.Erased] {
            fragment.map(view)
        }

        static func view(_ item: CommonMark.HTML.Fragment.Item) -> WHATWG.HTML.Erased {
            switch item {
            case .element(let element, let children): view(element, views(children))
            case .text(let text): WHATWG.HTML.Erased(text)
            case .raw(let html): WHATWG.HTML.Erased(WHATWG.HTML.Raw(html))
            case .block: WHATWG.HTML.Erased(WHATWG.HTML.Empty())
            case .inline(let node): WHATWG.HTML.Erased(node.plainText)
            }
        }

        static func view(_ element: CommonMark.HTML.Element, _ children: [WHATWG.HTML.Erased]) -> WHATWG.HTML.Erased {
            switch element {
            case .paragraph(let paragraph): WHATWG.HTML.Erased(paragraph { children })
            case .heading(let heading): view(heading, children)
            case .thematicBreak(let line): WHATWG.HTML.Erased(line)
            case .preformattedText(let preformatted): WHATWG.HTML.Erased(preformatted { children })

            case .code(let code, let names):
                WHATWG.HTML.Erased(code { children }.attribute(WHATWG.HTML.Class.Attribute.attribute, names?.description))

            case .blockQuote(let quote): WHATWG.HTML.Erased(quote { children })
            case .unorderedList(let list): WHATWG.HTML.Erased(list { children })
            case .orderedList(let list): WHATWG.HTML.Erased(list { children })
            case .listItem(let item): WHATWG.HTML.Erased(item { children })
            case .emphasis(let emphasis): WHATWG.HTML.Erased(emphasis { children })
            case .strongImportance(let strong): WHATWG.HTML.Erased(strong { children })
            case .anchor(let anchor, let title): WHATWG.HTML.Erased(anchor { children }.title(title))
            case .image(let image, let title): WHATWG.HTML.Erased(image.title(title))
            case .lineBreak(let lineBreak): WHATWG.HTML.Erased(lineBreak)
            }
        }

        static func view(_ heading: CommonMark.HTML.Element.Heading, _ children: [WHATWG.HTML.Erased]) -> WHATWG.HTML.Erased {
            switch heading {
            case .h1(let element): WHATWG.HTML.Erased(element { children })
            case .h2(let element): WHATWG.HTML.Erased(element { children })
            case .h3(let element): WHATWG.HTML.Erased(element { children })
            case .h4(let element): WHATWG.HTML.Erased(element { children })
            case .h5(let element): WHATWG.HTML.Erased(element { children })
            case .h6(let element): WHATWG.HTML.Erased(element { children })
            }
        }
    }
#endif
