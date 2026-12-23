#if Site
    public import CSS_HTML_Render

    extension HTML {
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
