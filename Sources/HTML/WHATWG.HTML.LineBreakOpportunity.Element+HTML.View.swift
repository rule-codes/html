import WHATWG_HTML

extension WHATWG.HTML.LineBreakOpportunity.Element: HTML.View, @retroactive Renderer.Document.View {
    public var body: HTML.Tag.Element<HTML.Empty> {
        HTML.Tag.Element(for: Self.self) { HTML.Empty() }
    }
}
