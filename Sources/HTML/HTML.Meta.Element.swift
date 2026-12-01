import HTML_Rendering
import HTML_Standard

extension HTML.Meta.Element {
    /// The theme color: `<meta name="theme-color" content="…">`, with an optional `media` query.
    public static func theme(
        _ color: HTML.Content.Attribute,
        media: HTML.Media.Attribute? = nil
    ) -> Self {
        Self(name: .themeColor, content: color, media: media)
    }

    /// Two theme colors, one for each color scheme.
    ///
    /// The light color has `media="(prefers-color-scheme: light)"`, the dark color
    /// `media="(prefers-color-scheme: dark)"`. Light comes first.
    @HTML.Builder
    public static func theme(
        light: HTML.Content.Attribute,
        dark: HTML.Content.Attribute
    ) -> some HTML.View {
        Self.theme(light, media: "(prefers-color-scheme: light)")
        Self.theme(dark, media: "(prefers-color-scheme: dark)")
    }
}
