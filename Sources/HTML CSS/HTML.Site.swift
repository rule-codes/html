#if CSS
    public import CSS

    extension HTML {
        /// What the head of every page of one site holds: its theme, its icons, its manifest and its
        /// style sheet. A page of the site is an `HTML.Site.Document`.
        public struct Site: Sendable, Hashable {
            public var theme: HTML.Theme
            public var style: Style
            public var icon: Icon?
            public var touchIcon: String?
            public var manifest: String?
            public var viewport: String

            public init(
                theme: HTML.Theme,
                style: Style,
                icon: Icon? = nil,
                touchIcon: String? = nil,
                manifest: String? = nil,
                viewport: String = "width=device-width, initial-scale=1"
            ) {
                self.theme = theme
                self.style = style
                self.icon = icon
                self.touchIcon = touchIcon
                self.manifest = manifest
                self.viewport = viewport
            }
        }
    }
#endif
