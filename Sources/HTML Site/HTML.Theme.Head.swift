#if Site
    public import CSS_HTML_Render
    import HTML

    extension HTML.Theme {
        public struct Head: Sendable {
            public let theme: HTML.Theme

            public init(_ theme: HTML.Theme) {
                self.theme = theme
            }
        }
    }

    extension HTML.Theme.Head: HTML.View {
        public var body: some HTML.View {
            HTML.meta(name: "color-scheme", content: "light dark")
            HTML.Meta.Element.theme(
                light: .init(value: theme.palette.page.light.description),
                dark: .init(value: theme.palette.page.dark.description)
            )
            HTML.Script.Element.js()
            if let stored = HTML.Theme.Script.stored(theme) {
                HTML.script { stored }
            }
        }
    }

    extension HTML.Theme.Head: Swift.Equatable {}
    extension HTML.Theme.Head: Swift.Hashable {}
#endif
