import WHATWG_HTML

@available(*, deprecated, message: "Use <s> for generic strikethrough or <del> for deleted text.")
extension WHATWG.HTML.Strike.Element {
    public func callAsFunction<Content: HTML.View>(
        @HTML.Builder _ content: () -> Content
    ) -> HTML.Tag.Element<Content> {
        HTML.Tag.Element(for: Self.self) { content() }
    }
}
