#if CSS
    public import CSS
    public import Domain
    public import Theme

    extension HTML {
        /// A site's look in the light and the dark scheme: its palette, the custom properties only
        /// it sets, and where the scheme a reader chose is kept.
        ///
        /// Without a key the page follows the system's scheme alone. With a key it also follows the
        /// reader's choice, which `HTML.Theme.Choice` buttons make and `HTML.Theme.Switching` keeps.
        public struct Theme: Sendable, Hashable {
            public var palette: Palette
            public var tokens: Theme::Theme.Product<[W3C.CSS.Declaration]>
            public var key: String?
            public var domain: Domain?

            public init(
                palette: Palette,
                tokens: Theme::Theme.Product<[W3C.CSS.Declaration]> = .init(uniform: []),
                key: String? = nil,
                domain: Domain? = nil
            ) {
                self.palette = palette
                self.tokens = tokens
                self.key = key
                self.domain = domain
            }
        }
    }
    extension HTML.Theme {
        /// Plain system colors: a white or a black page, near-black or near-white ink, and one blue.
        public static let plain = HTML.Theme(
            palette: HTML.Theme.Palette(
                page: .init(light: .hex("ffffff"), dark: .hex("000000")),
                surface: .init(light: .hex("f5f5f7"), dark: .hex("1c1c1e")),
                deep: .init(light: .hex("e8e8ed"), dark: .hex("2c2c2e")),
                raised: .init(light: .hex("ffffff"), dark: .hex("1c1c1e")),
                ink: .init(light: .hex("1d1d1f"), dark: .hex("f5f5f7")),
                soft: .init(light: .hex("6e6e73"), dark: .hex("a1a1a6")),
                faint: .init(light: .hex("86868b"), dark: .hex("6e6e73")),
                line: .init(light: .hex("d2d2d7"), dark: .hex("424245")),
                onInk: .init(light: .hex("ffffff"), dark: .hex("1d1d1f")),
                accent: .init(light: .hex("0071e3"), dark: .hex("4da3ff")),
                focus: .init(light: .hex("0071e3"), dark: .hex("4da3ff")),
                ok: .init(light: .hex("1a6b3c"), dark: .hex("7ddc9c")),
                warn: .init(light: .hex("9a5b00"), dark: .hex("ffb55c")),
                danger: .init(light: .hex("b3261e"), dark: .hex("ff8a80"))
            )
        )
    }
#endif
