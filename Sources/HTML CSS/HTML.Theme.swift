#if CSS
    public import CSS
    public import Theme

    extension HTML {
        /// A site's look in the light and the dark scheme: its palette, the custom properties only
        /// it sets, and where the scheme a reader chose is kept.
        ///
        /// Without a key the page follows the system's scheme alone. With a key it also follows the
        /// reader's choice, which `HTML.Theme.Choice` buttons make and `HTML.Theme.Switching` keeps.
        public struct Theme: Sendable, Hashable {
            public var palette: Palette
            public var tokens: Theme::Theme.Product<[W3C_CSS_Shared.Declaration]>
            public var key: String?

            public init(
                palette: Palette,
                tokens: Theme::Theme.Product<[W3C_CSS_Shared.Declaration]> = .init(uniform: []),
                key: String? = nil
            ) {
                self.palette = palette
                self.tokens = tokens
                self.key = key
            }
        }
    }

#endif
