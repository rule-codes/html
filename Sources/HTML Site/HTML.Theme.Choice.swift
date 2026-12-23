#if Site
    public import CSS_HTML_Render
    import HTML
    public import Theme

    extension HTML.Theme {
        public struct Choice<Glyph: HTML.View & Sendable>: Sendable {
            public let scheme: Theme::Theme?
            public let label: String
            public let glyph: Glyph

            public init(_ scheme: Theme::Theme?, label: String, glyph: Glyph) {
                self.scheme = scheme
                self.label = label
                self.glyph = glyph
            }
        }
    }

    extension HTML.Theme.Choice: HTML.View {
        public var body: some HTML.View {
            HTML.button { glyph }
                .attribute("type", "button")
                .attribute("data-theme-set", scheme?.description ?? "system")
                .attribute("aria-label", label)
                .attribute("title", label)
        }
    }
#endif
