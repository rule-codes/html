#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Configuration {

        public struct Style: Sendable {
            public var diagnostic: Diagnostic
            public var blockQuote: Quote
            public var icons: Icons

            public init(
                diagnostic: Diagnostic = .default,
                blockQuote: Quote = .default,
                icons: Icons = .default
            ) {
                self.diagnostic = diagnostic
                self.blockQuote = blockQuote
                self.icons = icons
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Style {
        public static var `default`: Self { .init() }
    }
#endif
