import WHATWG_HTML

extension WHATWG.HTML.OrderedList.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .reversed(self.reversed)
            .start(self.start)
            .type(self.type)
    }
}
