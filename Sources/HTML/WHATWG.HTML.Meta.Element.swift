import WHATWG_HTML

extension WHATWG.HTML.Meta.Element {
    public static func theme(
        _ color: WHATWG.HTML.Content.Attribute,
        media: WHATWG.HTML.Media.Attribute? = nil
    ) -> Self {
        Self(name: .themeColor, content: color, media: media)
    }

    @HTML.Builder
    public static func theme(
        light: WHATWG.HTML.Content.Attribute,
        dark: WHATWG.HTML.Content.Attribute
    ) -> some HTML.View {
        Self.theme(light, media: "(prefers-color-scheme: light)")
        Self.theme(dark, media: "(prefers-color-scheme: dark)")
    }
}
