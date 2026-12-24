import WHATWG_HTML

@available(*, deprecated, message: "Use CSS property 'white-space: nowrap' instead.")
extension WHATWG.HTML.NoBr.Element {
    public func callAsFunction<Content: HTML.View>(
        @HTML.Builder _ content: () -> Content
    ) -> HTML.Tag.Element<Content> {
        HTML.Tag.Element(for: Self.self) { content() }
    }
}
