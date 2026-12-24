import WHATWG_HTML

extension WHATWG.HTML.Option.Element: HTML.View, @retroactive Renderer.Document.View {
    public var body: some HTML.View {
        HTML.Tag.Element(for: Self.self)
            .disabled(self.disabled)
            .label(self.label)
            .selected(self.selected)
            .value(self.value)
    }

    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .disabled(self.disabled)
            .label(self.label)
            .selected(self.selected)
            .value(self.value)
    }
}
