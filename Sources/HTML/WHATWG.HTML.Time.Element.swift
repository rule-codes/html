import WHATWG_HTML

extension WHATWG.HTML.Time.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .dateTime(self.datetime)
    }
}
