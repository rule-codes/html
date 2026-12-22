#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Configuration.Style {

        public struct Icons: Sendable {
            public var link: @Sendable () -> WHATWG.HTML.Erased
            public var diagnostic: @Sendable (Markdown.HTML.Render.Diagnostic.Icon.Kind) -> WHATWG.HTML.Erased

            public init(
                link: @escaping @Sendable () -> WHATWG.HTML.Erased,
                diagnostic: @escaping @Sendable (Markdown.HTML.Render.Diagnostic.Icon.Kind) -> WHATWG.HTML.Erased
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
                    WHATWG.HTML.Erased {
                        Markdown.HTML.Render.Rendering.Link.Icon()
                    }
                },
                diagnostic: { kind in
                    WHATWG.HTML.Erased {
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
