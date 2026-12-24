#if SVG && CSS
    import CSS
    public import HTML
    public import HTML_CSS
    public import SVG

    extension SVG.View {
        public func style<Declarations: HTML.Declared>(
            _ declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> SVG._Attributes<Self> {
            attribute("style", declarations(HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration.description).joined(separator: ";"))
        }
    }
#endif
