#if CSS
    public import CSS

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
#endif
