#if CSS
    public import CSS
    import HTML
    public import HTML_Standard

    extension HTML.Theme {
        /// What a theme writes in a page's head: that the page has a light and a dark scheme, the
        /// browser's color behind it in each, the `js` class, and the reader's stored choice.
        ///
        /// Put it before the style sheets, so the stored choice holds from the first paint.
        public struct Head: Sendable {
            public let theme: HTML.Theme

            public init(_ theme: HTML.Theme) {
                self.theme = theme
            }
        }
    }

    extension HTML.Theme.Head: HTML.View {
        public var body: some HTML.View {
            meta(name: "color-scheme", content: "light dark")
            HTML.Meta.Element.theme(
                light: .init(value: theme.palette.page.light.description),
                dark: .init(value: theme.palette.page.dark.description)
            )
            HTML.Script.Element.js()
            if let stored = HTML.Theme.Script.stored(theme) {
                script { stored }
            }
        }
    }
#endif
