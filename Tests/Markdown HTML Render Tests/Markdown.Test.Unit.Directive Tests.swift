#if Markdown
    import Markdown_HTML_Render
    import Testing

    extension `Markdown Tests`.Test.Unit {
        @Suite
        struct `Directive` {
            @Test
            func `default directives suppress Comment`() {
                let directives = Markdown.HTML.Render.Configuration.Directives.default
                let result = directives.handler(
                    .init(
                        name: "Comment",
                        rawArguments: "",
                        arguments: [:],
                        children: WHATWG.HTML.Erased { WHATWG.HTML.Empty() }
                    )
                )
                if case .suppress = result {
                } else {
                    Issue.record("Expected .suppress for Comment directive")
                }
            }

            @Test
            func `default directives use default for unknown`() {
                let directives = Markdown.HTML.Render.Configuration.Directives.default
                let result = directives.handler(
                    .init(
                        name: "UnknownDirective",
                        rawArguments: "",
                        arguments: [:],
                        children: WHATWG.HTML.Erased { WHATWG.HTML.Empty() }
                    )
                )
                if case .useDefault = result {
                } else {
                    Issue.record("Expected .useDefault for unknown directive")
                }
            }

            @Test
            func `default directives render Button`() {
                let directives = Markdown.HTML.Render.Configuration.Directives.default
                let result = directives.handler(
                    .init(
                        name: "Button",
                        rawArguments: "https://example.com",
                        arguments: [:],
                        children: WHATWG.HTML.Erased { WHATWG.HTML.Text("Click me") }
                    )
                )
                if case .rendered = result {
                } else {
                    Issue.record("Expected .rendered for Button directive")
                }
            }

            @Test
            func `default directives render Video`() {
                let directives = Markdown.HTML.Render.Configuration.Directives.default
                let result = directives.handler(
                    .init(
                        name: "Video",
                        rawArguments: "",
                        arguments: ["source": "video.mp4"],
                        children: WHATWG.HTML.Erased { WHATWG.HTML.Empty() }
                    )
                )
                if case .rendered = result {
                } else {
                    Issue.record("Expected .rendered for Video directive")
                }
            }

            @Test
            func `adding combines directive handlers`() {
                let custom = Markdown.HTML.Render.Configuration.Directives { directive in
                    switch directive.name {
                    case "Custom": .suppress
                    default: .useDefault
                    }
                }
                let combined = Markdown.HTML.Render.Configuration.Directives.default.adding(custom)

                let commentResult = combined.handler(
                    .init(
                        name: "Comment",
                        rawArguments: "",
                        arguments: [:],
                        children: WHATWG.HTML.Erased { WHATWG.HTML.Empty() }
                    )
                )
                if case .suppress = commentResult {
                } else {
                    Issue.record("Expected .suppress for Comment in combined")
                }

                let customResult = combined.handler(
                    .init(
                        name: "Custom",
                        rawArguments: "",
                        arguments: [:],
                        children: WHATWG.HTML.Erased { WHATWG.HTML.Empty() }
                    )
                )
                if case .suppress = customResult {
                } else {
                    Issue.record("Expected .suppress for Custom in combined")
                }
            }
        }
    }
#endif
