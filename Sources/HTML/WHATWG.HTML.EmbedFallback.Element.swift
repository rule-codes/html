import WHATWG_HTML

@available(*, deprecated, message: "The <noembed> element is deprecated. Modern browsers support <embed>.")
extension WHATWG.HTML.EmbedFallback.Element {
    public func callAsFunction<Content: HTML.View>(
        @HTML.Builder _ content: () -> Content
    ) -> HTML.Tag.Element<Content> {
        HTML.Tag.Element(for: Self.self) { content() }
    }
}
