#if Site
    public import HTML_CSS
    import HTML_SVG
    import Theme

    extension HTML.Site.Sidebar {
        /// The words of the control that chooses the page's scheme: its name, and the three choices.
        public struct Themes: Sendable, Hashable {
            public var name: String
            public var system: String
            public var light: String
            public var dark: String

            public init(name: String, system: String, light: String, dark: String) {
                self.name = name
                self.system = system
                self.light = light
                self.dark = dark
            }
        }
    }

    extension HTML.Site.Sidebar.Themes: HTML.View {
        /// Three buttons, which work where the page holds `HTML.Theme.Switching` for a theme with a key.
        public var body: some HTML.View {
            HTML.span {
                HTML.Theme.Choice(nil, label: system, glyph: HTML.Site.Glyph.screen)
                HTML.Theme.Choice(.light, label: light, glyph: HTML.Site.Glyph.sun)
                HTML.Theme.Choice(.dark, label: dark, glyph: HTML.Site.Glyph.moon)
            }
            .class(HTML.Site.Class.themes)
            .attribute("role", "group")
            .attribute("aria-label", name)
        }
    }
#endif
