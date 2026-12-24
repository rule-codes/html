import WHATWG_HTML

extension WHATWG.HTML.OptionGroup.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .disabled(self.disabled)
            .label(self.label)
    }
}
