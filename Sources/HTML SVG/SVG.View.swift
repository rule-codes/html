#if SVG && CSS
    public import CSS
    public import CSS_HTML_Render
    public import HTML
    public import SVG_Render

    extension SVG.View {
        public func style<Declarations: W3C.CSS.HTML.Render.Declared>(
            _ declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> SVG._Attributes<Self> {
            attribute("style", declarations(HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration.description).joined(separator: ";"))
        }
    }
#endif
