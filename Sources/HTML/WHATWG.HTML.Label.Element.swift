import WHATWG_HTML

extension WHATWG.HTML.Label.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .for(self.for)
    }
}
