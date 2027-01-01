#if Markdown
    public import CommonMark
    public import HTML

    extension CommonMark.Document {
        public struct View: HTML::HTML.View, Sendable {
            public let document: CommonMark.Document
            public let trust: Markdown.HTML.Trust
        }
    }

    extension CommonMark.Document.View {
        public init(_ document: CommonMark.Document, trust: Markdown.HTML.Trust = .untrusted) {
            self.document = document
            self.trust = trust
        }

        public var body: [HTML.Erased] {
            return Self.views(CommonMark.HTML.Fragment(CommonMark.HTML.nodes(document)), trust: trust)
        }
    }

    extension CommonMark.Document.View {
        static func views(_ fragment: CommonMark.HTML.Fragment, trust: Markdown.HTML.Trust) -> [HTML.Erased] {
            fragment.map { view($0, trust: trust) }
        }

        static func view(_ item: CommonMark.HTML.Fragment.Item, trust: Markdown.HTML.Trust) -> HTML.Erased {
            switch trust.admitted(item) {
            case .element(let element, let children): view(element, views(children, trust: trust))
            case .text(let text): HTML.Erased(text)
            case .raw(let html): HTML.Erased(HTML.Raw(html))
            case .block: HTML.Erased(HTML.Empty())
            case .inline(let node): HTML.Erased(node.plainText)
            }
        }

        static func view(_ element: CommonMark.HTML.Element, _ children: [HTML.Erased]) -> HTML.Erased {
            switch element {
            case .paragraph(let paragraph): HTML.Erased(paragraph { children })
            case .heading(let heading): view(heading, children)
            case .thematicBreak(let line): HTML.Erased(line)
            case .preformattedText(let preformatted): HTML.Erased(preformatted { children })

            case .code(let code, let names):
                HTML.Erased(code { children }.attribute(WHATWG.HTML.Class.Attribute.attribute, names?.description))

            case .blockQuote(let quote): HTML.Erased(quote { children })
            case .unorderedList(let list): HTML.Erased(list { children })
            case .orderedList(let list): HTML.Erased(list { children })
            case .listItem(let item): HTML.Erased(item { children })
            case .emphasis(let emphasis): HTML.Erased(emphasis { children })
            case .strongImportance(let strong): HTML.Erased(strong { children })
            case .anchor(let anchor, let title): HTML.Erased(anchor { children }.title(title))
            case .image(let image, let title): HTML.Erased(image.title(title))
            case .lineBreak(let lineBreak): HTML.Erased(lineBreak)
            }
        }

        static func view(_ heading: CommonMark.HTML.Element.Heading, _ children: [HTML.Erased]) -> HTML.Erased {
            switch heading {
            case .h1(let element): HTML.Erased(element { children })
            case .h2(let element): HTML.Erased(element { children })
            case .h3(let element): HTML.Erased(element { children })
            case .h4(let element): HTML.Erased(element { children })
            case .h5(let element): HTML.Erased(element { children })
            case .h6(let element): HTML.Erased(element { children })
            }
        }
    }

    extension CommonMark.Document.View: Swift.Equatable {}
    extension CommonMark.Document.View: Swift.Hashable {}
#endif
