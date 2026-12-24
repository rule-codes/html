import WHATWG_HTML

extension WHATWG.HTML.Details.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .open(self.open)
            .name(self.name)
    }
}
