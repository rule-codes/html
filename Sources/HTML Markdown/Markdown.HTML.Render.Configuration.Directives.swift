#if Markdown
    import Apple_DocC
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout

    extension Markdown.HTML.Render.Configuration {

        public struct Directives: Sendable {
            public var handler: @Sendable (Directive) -> Markdown.HTML.Render.Configuration.Directives.Directive.Result

            public init(
                _ handler:
                    @escaping @Sendable (Directive) ->
                    Markdown.HTML.Render.Configuration.Directives.Directive.Result
            ) {
                self.handler = handler
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Directives {
        public static var `default`: Self {
            .init { directive in
                switch directive.name {
                case "Button":
                    .rendered(
                        HTML.Erased {
                            HTML.Layout.vertical(alignment: .center) {
                                WHATWG.HTML.Anchor.Element(href: .init(directive.address(directive.arguments.first?.value) ?? "")) {
                                    directive.children
                                }
                                .css
                                .margin(W3C.CSS.Margin.sides(vertical: .rem(0.5), horizontal: .zero))
                            }
                        }
                    )

                case "Comment":
                    .suppress

                case "Video":
                    .rendered(
                        HTML.Erased {
                            WHATWG.HTML.Video.Element {
                                WHATWG.HTML.Source.Element(
                                    src: directive.address(directive["source"]).map(WHATWG.HTML.Src.Attribute.init)
                                )
                            }
                            .attribute("poster", directive.address(directive["poster"]))
                            .attribute("controls")
                            .attribute("playsinline")
                            .css
                            .objectFit(.cover)
                            .marginBottom(W3C.CSS.MarginBottom.rem(1))
                        }
                    )

                default:
                    .useDefault
                }
            }
        }

        public func adding(_ other: Markdown.HTML.Render.Configuration.Directives) -> Self {
            Markdown.HTML.Render.Configuration.Directives { directive in
                switch self.handler(directive) {
                case .useDefault:
                    return other.handler(directive)

                case let result:
                    return result
                }
            }
        }
    }
#endif
