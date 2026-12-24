import WHATWG_HTML

extension WHATWG.HTML.Area.Element: HTML.View, @retroactive Renderer.Document.View {
    public var body: some HTML.View {
        HTML.Tag.Element(for: Self.self) { HTML.Empty() }

            .attribute("shape", self.shape?.label)
            .attribute("coords", self.coords)
            .alt(self.alt)
            .href(self.href)
            .download(download)
            .ping(ping)
            .referrerPolicy(referrerpolicy)
            .rel(rel)
            .target(target)
    }
}
