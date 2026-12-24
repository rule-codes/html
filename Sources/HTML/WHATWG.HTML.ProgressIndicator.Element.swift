import WHATWG_HTML

extension WHATWG.HTML.ProgressIndicator.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .max(self.maximum)
            .value(self.value)
    }
}
