import WHATWG_HTML

extension WHATWG.HTML.Form.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .accept((self as any Accepting).accept)
            .acceptCharset(self.acceptCharset)
            .autocapitalize(self.autocapitalize)
            .autocomplete(self.autocomplete)
            .name(self.name)
            .rel(self.rel)
            .action(self.action)
            .EncType(self.enctype)
            .method(self.method)
            .novalidate(self.novalidate)
            .target(self.target)
    }
}
