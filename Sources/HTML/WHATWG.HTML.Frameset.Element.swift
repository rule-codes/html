import WHATWG_HTML

@available(*, deprecated, message: "Use <iframe> and modern CSS layout instead.")
extension WHATWG.HTML.Frameset.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .cols(self.cols)
            .rows(self.rows)
    }
}
