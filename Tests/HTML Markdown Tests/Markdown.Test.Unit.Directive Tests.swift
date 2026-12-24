#if Markdown
    import Apple_DocC
    import HTML
    import HTML_Markdown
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
                        arguments: [],
                        children: HTML.Erased { HTML.Empty() }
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
                        arguments: [],
                        children: HTML.Erased { HTML.Empty() }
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
                        arguments: [.init(value: "https://example.com")],
                        children: HTML.Erased { HTML.Text("Click me") }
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
                        arguments: [.init(name: "source", value: "video.mp4")],
                        children: HTML.Erased { HTML.Empty() }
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
                        arguments: [],
                        children: HTML.Erased { HTML.Empty() }
                    )
                )
                if case .suppress = commentResult {
                } else {
                    Issue.record("Expected .suppress for Comment in combined")
                }

                let customResult = combined.handler(
                    .init(
                        name: "Custom",
                        arguments: [],
                        children: HTML.Erased { HTML.Empty() }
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
