import WHATWG_HTML
import WHATWG_HTML_Render

extension HTML.Meta.Element {
    public static func theme(
        _ color: HTML.Content.Attribute,
        media: HTML.Media.Attribute? = nil
    ) -> Self {
        Self(name: .themeColor, content: color, media: media)
    }

    @HTML.Builder
    public static func theme(
        light: HTML.Content.Attribute,
        dark: HTML.Content.Attribute
    ) -> some HTML.View {
        Self.theme(light, media: "(prefers-color-scheme: light)")
        Self.theme(dark, media: "(prefers-color-scheme: dark)")
    }
}
