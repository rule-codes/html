#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Choices: Sendable, Hashable {
            public var label: String?
            public var options: [Option]

            public init(_ label: String? = nil, options: [Option]) {
                self.label = label
                self.options = options
            }
        }
    }

    extension HTML.Site.Choices: HTML.View {
        public var body: some HTML.View {
            HTML.p {
                if let label {
                    label + " "
                }
                options.enumerated().map { index, option in
                    HTML.span {
                        if index > 0 { " · " }
                        if option.chosen {
                            HTML.strong { option.label }
                        } else {
                            HTML.a(href: .init(value: option.address)) { option.label }
                        }
                    }
                }
            }
            .class(HTML.Site.Class.soft)
        }
    }
#endif
