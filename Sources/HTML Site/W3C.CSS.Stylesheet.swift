#if Site
    public import CSS
    import CSS_HTML_Render

    extension W3C.CSS.Stylesheet {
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
