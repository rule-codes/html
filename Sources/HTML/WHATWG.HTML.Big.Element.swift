import WHATWG_HTML

@available(*, deprecated, message: "Use CSS for styling instead")
extension WHATWG.HTML.Big.Element {
    public func callAsFunction<Content: HTML.View>(
        @HTML.Builder _ content: () -> Content
    ) -> HTML.Tag.Element<Content> {
        HTML.Tag.Element(for: Self.self) { content() }
    }
}
