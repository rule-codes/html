#if Markdown
    import CSS_Theming
    import HTML
    import HTML_CSS

    extension Markdown.HTML.Render.Configuration.Style {

        public struct Icons: Sendable {
            public var link: @Sendable () -> HTML.Erased
            public var diagnostic: @Sendable (Markdown.HTML.Render.Diagnostic.Icon.Kind) -> HTML.Erased

            public init(
                link: @escaping @Sendable () -> HTML.Erased,
                diagnostic: @escaping @Sendable (Markdown.HTML.Render.Diagnostic.Icon.Kind) -> HTML.Erased
            ) {
                self.link = link
                self.diagnostic = diagnostic
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Style.Icons {

        public static var `default`: Self {
            .init(
                link: {
                    HTML.Erased {
                        Markdown.HTML.Render.Rendering.Link.Icon()
                    }
                },
                diagnostic: { kind in
                    HTML.Erased {
                        switch kind {
                        case .error:
                            Markdown.HTML.Render.Diagnostic.Icon.error

                        case .failure:
                            Markdown.HTML.Render.Diagnostic.Icon.failure

                        case .warning:
                            Markdown.HTML.Render.Diagnostic.Icon.warning
                        }
                    }
                }
            )
        }
    }
#endif
