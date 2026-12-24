import WHATWG_HTML

@available(*, deprecated, message: "Use <ul> instead.")
extension WHATWG.HTML.Directory.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .compact(self.compact)
    }
}
