#if Site
    import CSS
    public import HTML
    public import Highlighting

    extension HTML.Site {
        public struct Code: Sendable, Hashable {
            public let text: String
            public let lines: [[Highlighting.Token]]?
            public let copy: String?
            public let copied: String

            public init(_ text: String, lines: [[Highlighting.Token]]? = nil, copy: String? = nil, copied: String = "Copied") {
                self.text = text
                self.lines = lines
                self.copy = copy
                self.copied = copied
            }
        }
    }

    extension HTML.Site.Code: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                if let copy {
                    HTML.button {
                        HTML.span {}.class(HTML.Site.Class.sheets)
                        HTML.span { copy }
                            .attribute("data-copy-tip", "")
                            .attribute("aria-hidden", "true")
                            .class(HTML.Site.Class.label)
                    }
                    .attribute("type", "button")
                    .attribute("aria-label", copy)
                    .attribute("data-copy", text)
                    .attribute("data-copied", copied)
                    .class(HTML.Site.Class.copy)
                }
                HTML.pre {
                    HTML.code {
                        if let lines {
                            HTML.Site.Code.runs(lines).map(HTML.Site.Code.Run.init)
                        } else {
                            text
                        }
                    }
                }
                .class(HTML.Site.Class.code)
            }
            .class(HTML.Site.Class.snippet)
        }
    }

    extension HTML.Site.Code {
        static func runs(_ lines: [[Highlighting.Token]]) -> [Highlighting.Token] {
            var runs: [Highlighting.Token] = []
            for (index, line) in lines.enumerated() {
                if index > 0 { runs.append(Highlighting.Token(text: "\n", role: .plain)) }
                runs += line
            }
            return runs
        }
    }
#endif
