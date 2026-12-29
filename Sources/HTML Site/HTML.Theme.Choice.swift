#if Site
    import HTML
    public import HTML_CSS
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

    extension HTML.Theme.Choice: Swift.Equatable where Glyph: Swift.Equatable {}
    extension HTML.Theme.Choice: Swift.Hashable where Glyph: Swift.Hashable {}
#endif
