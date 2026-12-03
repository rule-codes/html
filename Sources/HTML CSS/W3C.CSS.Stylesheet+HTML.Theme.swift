#if CSS
    public import CSS
    public import Theme

    extension W3C.CSS.Stylesheet {
        /// The theme's custom properties, and the scheme the page is drawn in.
        ///
        /// The light values and the light scheme are on `:root`. The dark values and the dark scheme
        /// are under `@media (prefers-color-scheme: dark)` on `:root:not([data-theme="light"])`, and
        /// again on `:root[data-theme="dark"]`. A page without `data-theme` follows the system; a page
        /// whose root has `data-theme="light"` or `"dark"` is drawn in that scheme.
        public init(_ theme: HTML.Theme) {
            let root = W3C.CSS.Selector.pseudo(.root)
            let light = HTML.Theme.Palette.declarations(theme.palette, in: .light) + theme.tokens.light
            let dark = HTML.Theme.Palette.declarations(theme.palette, in: .dark) + theme.tokens.dark
            self.init([
                .style(root, light + HTML.Empty().css.colorScheme(.light).declared.map(\.declaration)),
                .media(.prefersColorScheme(.dark)) {
                    W3C.CSS.Rule.style(
                        root.pseudo(.not([W3C.CSS.Selector.attribute("data-theme", .equal, "light")])),
                        dark + HTML.Empty().css.colorScheme(.dark).declared.map(\.declaration)
                    )
                },
                .style(
                    root.attribute("data-theme", .equal, "dark"),
                    dark + HTML.Empty().css.colorScheme(.dark).declared.map(\.declaration)
                ),
            ])
        }
    }

    extension HTML.Theme.Palette {
        /// One declaration per color, in the order the palette lists them.
        public static func declarations(
            _ palette: Self,
            in theme: Theme::Theme
        ) -> [W3C_CSS_Shared.Declaration] {
            typealias Variable = HTML.Theme.Variable
            let colors: [(Variable.Color, DarkModeColor)] = [
                (Variable.page, palette.page),
                (Variable.surface, palette.surface),
                (Variable.deep, palette.deep),
                (Variable.raised, palette.raised),
                (Variable.ink, palette.ink),
                (Variable.soft, palette.soft),
                (Variable.faint, palette.faint),
                (Variable.line, palette.line),
                (Variable.onInk, palette.onInk),
                (Variable.accent, palette.accent),
                (Variable.focus, palette.focus),
                (Variable.ok, palette.ok),
                (Variable.warn, palette.warn),
                (Variable.danger, palette.danger),
            ]
            return colors.map { variable, color in
                variable(theme == .light ? color.light : color.dark)
            }
        }
    }
#endif
