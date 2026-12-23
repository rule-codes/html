#if Markdown
    import Apple
    import Apple_DocC
    import CSS_HTML_Render
    import CSS_Theming
    import Cardinal
    import CommonMark
    import GitHub_GFM
    import WHATWG_HTML_Render
    import Renderer
    import Renderer_Document
    import Standard_Library_Extensions

    extension Markdown.HTML.Render.Rendering {

        struct Converter {
            let rendering: Markdown.HTML.Render.Rendering
            let configuration: Markdown.HTML.Render.Configuration
            let previewOnly: Bool
            var keepsActions = true

            private var currentTimestamp: Markdown.HTML.Render.Timestamp?
            private var currentSection: (title: String, id: String, level: Int)?
            private var existingSlugs: Swift.Set<String> = []
            var sections: [Markdown.HTML.Render.Section] = []

            init(
                configuration: Markdown.HTML.Render.Configuration,
                rendering: Markdown.HTML.Render.Rendering,
                previewOnly: Bool
            ) {
                self.rendering = rendering
                self.configuration = configuration
                self.previewOnly = previewOnly
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Converter {
        typealias Actions = [Renderer.Document.Action]

        mutating func render(_ document: CommonMark.Document) -> Actions {
            var actions: Actions = []
            for block in Apple.DocC.Aside.read(document.blocks) {
                if previewOnly && sections.count > 1 { break }
                actions.append(contentsOf: render(CommonMark.HTML.Fragment(CommonMark.HTML.nodes([block]))))
            }
            return actions
        }

        mutating func render(_ blocks: [CommonMark.Block]) -> Actions {
            render(CommonMark.HTML.Fragment(CommonMark.HTML.nodes(Apple.DocC.Aside.read(blocks))))
        }

        mutating func render(_ nodes: CommonMark.HTML.Fragment) -> Actions {
            var actions: Actions = []
            for node in nodes {
                actions.append(contentsOf: render(node))
            }
            return actions
        }

        mutating func render(_ node: CommonMark.HTML.Fragment.Item) -> Actions {
            switch node {
            case .element(let element, let children):
                return render(element, children: children)

            case .text(let text):
                return rendering.text.render(.init(text: text))

            case .raw(let html):
                return [.raw(html.utf8.map { .init(bitPattern: $0) })]

            case .block(let node):
                if let directive = node as? Apple.DocC.Directive {
                    return render(directive)
                }
                if let aside = node as? Apple.DocC.Aside {
                    return render(aside)
                }
                return render(extension: node)

            case .inline(let node):
                return render(extension: node)
            }
        }

        mutating func render(_ element: CommonMark.HTML.Element, children: CommonMark.HTML.Fragment) -> Actions {
            switch element {
            case .paragraph:
                return rendering.paragraph.render(.init(children: render(children)))

            case .heading(let heading):
                let plainText = String(Self.plainText(children).map { $0 == "\n" ? " " : $0 })
                let slug = generateSlug(for: plainText)
                let level = Int(UInt(heading.level))
                currentSection = (title: plainText, id: slug, level: level)
                return rendering.heading.render(
                    .init(
                        level: level,
                        slug: slug,
                        plainText: plainText,
                        children: render(children)
                    )
                )

            case .thematicBreak:
                return rendering.break.thematic.render()

            case .preformattedText:
                var info: Substring?
                var code: CommonMark.HTML.Fragment = children
                if case .element(.code(_, let `class`), let content)? = children.first {
                    info = `class`.map { $0.description.dropFirst("language-".count) }
                    code = content
                }
                let parts = info?.split(separator: ":", maxSplits: 2)
                return rendering.codeBlock.render(
                    .init(
                        language: parts?.first.map(String.init),
                        code: Self.plainText(code),
                        highlightLines: parts?.dropFirst().first.map(String.init)
                    )
                )

            case .code:
                return rendering.inlineCode.render(.init(code: Self.plainText(children)))

            case .blockQuote:
                return render(Apple.DocC.Aside(kind: .note, blocks: []), children: render(children))

            case .unorderedList:
                return rendering.list.render(.init(isOrdered: false, children: render(children)))

            case .orderedList:
                return rendering.list.render(.init(isOrdered: true, children: render(children)))

            case .listItem:
                return rendering.list.item.render(.init(children: render(children)))

            case .emphasis:
                return rendering.emphasis.render(.init(children: render(children)))

            case .strongImportance:
                return rendering.strong.render(.init(children: render(children)))

            case .anchor(let anchor, let title):
                let destination = anchor.href?.description
                return rendering.link.render(
                    .init(
                        destination: destination.flatMap { $0.isEmpty ? nil : $0 },
                        title: title?.description,
                        children: render(children)
                    )
                )

            case .image(let image, let title):
                let source = image.src?.description
                return rendering.image.render(
                    .init(
                        source: source.flatMap { $0.isEmpty ? nil : $0 },
                        alt: image.alt?.description,
                        title: title?.description
                    )
                )

            case .lineBreak:
                return rendering.break.line.render()
            }
        }

        mutating func render(_ aside: Apple.DocC.Aside) -> Actions {
            render(aside, children: render(aside.blocks))
        }

        func render(_ aside: Apple.DocC.Aside, children: Actions) -> Actions {
            let diagnosticLevel = configuration.style.diagnostic.level(aside.kind.name)
            return rendering.blockQuote.render(
                .init(
                    kind: aside.kind.displayName,
                    children: children,
                    isDiagnostic: diagnosticLevel != nil,
                    diagnosticLevel: diagnosticLevel,
                    style: configuration.style.blockQuote
                )
            )
        }

        static func plainText(_ nodes: CommonMark.HTML.Fragment) -> String {
            var text = ""
            for node in nodes {
                switch node {
                case .element(.image(let image, _), _):
                    if let alt = image.alt { text += alt.description }

                case .element(.lineBreak, _):
                    break

                case .element(_, let children):
                    text += plainText(children)

                case .text(let content), .raw(let content):
                    text += content

                case .inline(let node):
                    text += node.plainText

                case .block:
                    break
                }
            }
            return text
        }
    }

    extension Markdown.HTML.Render.Rendering.Converter {
        mutating func render(_ directive: Apple.DocC.Directive) -> Actions {
            if directive.name == "T" {
                let segments = directive.arguments.joined().split(separator: ", ")
                guard let segment = segments.first else { return [] }
                let timestamp = Markdown.HTML.Render.Timestamp(
                    format: String(segment),
                    speaker: segments.dropFirst().first.map { String($0) },
                    hook: configuration.timestamp
                )
                currentTimestamp = timestamp
                if let currentSection {
                    sections.append(
                        Markdown.HTML.Render.Section(
                            title: currentSection.title,
                            id: currentSection.id,
                            level: currentSection.level,
                            timestamp: timestamp
                        )
                    )
                    self.currentSection = nil
                }
                return keepsActions ? Markdown.HTML.Render.Rendering.capture { timestamp } : []
            }

            var copy = self
            let childActions = copy.render(directive.blocks)
            self = copy

            let childrenView = WHATWG.HTML.Erased { Markdown.HTML.Render.Rendering.Replay(actions: childActions) }
            let handled = Markdown.HTML.Render.Configuration.Directives.Directive(
                name: directive.name,
                rawArguments: directive.arguments.joined(separator: " "),
                arguments: Self.arguments(directive.arguments.joined()),
                children: childrenView
            )

            switch configuration.directives.handler(handled) {
            case .rendered(let view):
                return Markdown.HTML.Render.Rendering.capture { view }

            case .suppress:
                return []

            case .useDefault:
                return childActions
            }
        }

        private mutating func generateSlug(for text: String) -> String {
            let slug = configuration.slugGenerator.generate(
                .init(text: text, existingSlugs: existingSlugs)
            )
            existingSlugs.insert(slug)
            return slug
        }

        static func arguments(_ text: String) -> [String: String] {
            var result: [String: String] = [:]
            var remaining = Substring(text)
            while !remaining.isEmpty {
                remaining = remaining.drop { $0.isWhitespace || $0 == "," }
                guard !remaining.isEmpty else { break }

                guard let colonIndex = remaining.firstIndex(of: ":") else { break }
                let key = String(
                    remaining[..<colonIndex].trimming(where: { $0.isWhitespace && !$0.isNewline })
                )
                remaining = remaining[remaining.index(after: colonIndex)...]

                remaining = remaining.drop { $0.isWhitespace }
                guard let firstChar = remaining.first else { break }

                if firstChar == "\"" || firstChar == "'" {
                    let quote = firstChar
                    remaining = remaining.dropFirst()
                    var endQuote = remaining.startIndex
                    while endQuote < remaining.endIndex, remaining[endQuote] != quote {
                        endQuote = remaining.index(after: endQuote)
                    }
                    if endQuote < remaining.endIndex {
                        result[key] = String(remaining[..<endQuote])
                        remaining = remaining[remaining.index(after: endQuote)...]
                    }
                } else {
                    var endIndex = remaining.startIndex
                    while endIndex < remaining.endIndex,
                        remaining[endIndex] != ",", !remaining[endIndex].isWhitespace
                    {
                        endIndex = remaining.index(after: endIndex)
                    }
                    result[key] = String(remaining[..<endIndex])
                    remaining = remaining[endIndex...]
                }
            }
            return result
        }
    }

    extension Markdown.HTML.Render.Rendering.Converter {
        mutating func render(extension node: some CommonMark.Block.Extension) -> Actions {
            if let table = node as? GitHub.GFM.Table {
                return render(table)
            }
            if let task = node as? GitHub.GFM.Task {
                return rendering.task.render(.init(isChecked: task.isChecked))
            }
            return []
        }

        mutating func render(extension node: some CommonMark.Inline.Extension) -> Actions {
            if let strikethrough = node as? GitHub.GFM.Strikethrough {
                return rendering.strikethrough.render(.init(children: render(inlines: strikethrough.content)))
            }
            return []
        }

        mutating func render(inlines: [CommonMark.Inline]) -> Actions {
            render(CommonMark.HTML.Fragment(CommonMark.HTML.nodes(inlines)))
        }

        mutating func render(_ table: GitHub.GFM.Table) -> Actions {
            let head = render(table.head, cell: "th", alignments: table.alignments)
            var body: Actions = []
            for row in table.rows {
                body.append(.push(.element(tagName: "tr", isBlock: true, isVoid: false, isPreElement: false)))
                body.append(contentsOf: render(row, cell: "td", alignments: table.alignments))
                body.append(.pop(.element(isBlock: true)))
            }
            return rendering.table.render(.init(head: head, body: body, hasHead: true, hasBody: !table.rows.isEmpty))
        }

        mutating func render(
            _ row: GitHub.GFM.Table.Row,
            cell name: String,
            alignments: [GitHub.GFM.Table.Alignment?]
        ) -> Actions {
            var actions: Actions = []
            for (cell, alignment) in zip(row.cells, alignments) {
                switch alignment {
                case .left: actions.append(.attribute(set: "align", value: "left"))
                case .center: actions.append(.attribute(set: "align", value: "center"))
                case .right: actions.append(.attribute(set: "align", value: "right"))
                case nil: break
                }
                actions.append(.push(.element(tagName: name, isBlock: false, isVoid: false, isPreElement: false)))
                actions.append(contentsOf: render(inlines: cell))
                actions.append(.pop(.element(isBlock: false)))
            }
            return actions
        }
    }
#endif
