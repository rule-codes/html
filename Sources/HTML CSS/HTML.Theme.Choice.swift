#if CSS
    public import CSS
    import HTML
    public import Theme

    extension HTML.Theme {
        /// A button that sets the page's scheme: `light`, `dark`, or the system's when `scheme` is nil.
        ///
        /// It works where the page holds `HTML.Theme.Switching` for a theme with a key.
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
            button { glyph }
                .attribute("type", "button")
                .attribute("data-theme-set", scheme?.description ?? "system")
                .attribute("aria-label", label)
                .attribute("title", label)
        }
    }

    extension HTML.Theme {
        /// The script that makes `HTML.Theme.Choice` buttons work; nothing for a theme without a key.
        ///
        /// Put it at the end of the body.
        public struct Switching: Sendable {
            public let theme: HTML.Theme

            public init(_ theme: HTML.Theme) {
                self.theme = theme
            }
        }
    }

    extension HTML.Theme.Switching: HTML.View {
        public var body: some HTML.View {
            if let switching = HTML.Theme.Script.switching(theme) {
                script { switching }
            }
        }
    }
#endif
