#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Steps: Sendable, Hashable {
            public var steps: [Step]

            public init(_ steps: [Step]) {
                self.steps = steps
            }
        }
    }

    extension HTML.Site.Steps: HTML.View {
        public var body: some HTML.View {
            HTML.ol {
                steps.map { step in
                    HTML.li {
                        HTML.strong { step.title }
                        " "
                        step.text
                    }
                }
            }
        }
    }
#endif
