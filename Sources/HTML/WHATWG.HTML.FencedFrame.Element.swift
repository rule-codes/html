import WHATWG_HTML

extension WHATWG.HTML.FencedFrame.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .allow(self.allow)
            .height(self.height)
            .width(self.width)
    }
}
