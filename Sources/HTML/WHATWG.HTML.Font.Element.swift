import WHATWG_HTML

@available(*, deprecated, message: "Use CSS for font styling instead.")
extension WHATWG.HTML.Font.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .color(self.color)
            .face(self.face)
            .size(self.size)
    }
}
