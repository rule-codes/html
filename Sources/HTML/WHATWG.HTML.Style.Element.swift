import WHATWG_HTML

extension WHATWG.HTML.Style.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .media(media)
            .blocking(blocking)
            .nonce(nonce)
            .title(title)
    }
}
