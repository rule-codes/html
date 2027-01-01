#if Markdown
    import Apple
    import Apple_DocC
    import Cardinal
    import CommonMark
    import CSS_Theming
    import GitHub_GFM
    import HTML
    import HTML_CSS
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
            private var currentSection: (title: String, id: String, level: Cardinal)?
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
            switch configuration.trust.admitted(node) {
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
                currentSection = (title: plainText, id: slug, level: heading.level)
                return rendering.heading.render(
                    .init(
                        level: heading.level,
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

                case .element(.lineBreak, _), .block:
                    break

                case .element(_, let children):
                    text += plainText(children)

                case .text(let content), .raw(let content):
                    text += content

                case .inline(let node):
                    text += node.plainText
                }
            }
            return text
        }
    }

    extension Markdown.HTML.Render.Rendering.Converter {
        mutating func render(_ directive: Apple.DocC.Directive) -> Actions {
            if directive.name == "T" {
                guard let time = directive.arguments.first else { return [] }
                let timestamp = Markdown.HTML.Render.Timestamp(
                    format: time.value,
                    speaker: directive.arguments.dropFirst().first?.value,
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

            let childrenView = HTML.Erased { Markdown.HTML.Render.Rendering.Replay(actions: childActions) }
            let handled = Markdown.HTML.Render.Configuration.Directives.Directive(
                name: directive.name,
                arguments: directive.arguments,
                children: childrenView,
                trust: configuration.trust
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
    }

    extension Markdown.HTML.Render.Rendering.Converter {
        mutating func render(extension node: some CommonMark.Block.Extension) -> Actions {
            var actions: Actions = []
            if let table = node as? GitHub.GFM.Table {
                actions = render(table)
            }
            if let task = node as? GitHub.GFM.Task {
                actions = rendering.task.render(.init(isChecked: task.isChecked))
            }
            return actions
        }

        mutating func render(extension node: some CommonMark.Inline.Extension) -> Actions {
            var actions: Actions = []
            if let strikethrough = node as? GitHub.GFM.Strikethrough {
                actions = rendering.strikethrough.render(.init(children: render(inlines: strikethrough.content)))
            }
            return actions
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
                let written =
                    switch alignment {
                    case .left: "left"
                    case .center: "center"
                    case .right: "right"
                    case nil: String?.none
                    }
                if let written {
                    actions.append(.push(.attributes))
                    actions.append(.attribute(set: "align", value: written))
                }
                actions.append(.push(.element(tagName: name, isBlock: false, isVoid: false, isPreElement: false)))
                actions.append(contentsOf: render(inlines: cell))
                actions.append(.pop(.element(isBlock: false)))
                if written != nil { actions.append(.pop(.attributes)) }
            }
            return actions
        }
    }
#endif
