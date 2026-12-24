import WHATWG_HTML

extension WHATWG.HTML.BidirectionalTextOverride.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .dir(self.dir)
    }
}
