#if SVG && CSS
    public import CSS
    public import HTML
    public import SVG_Rendering

    extension SVG.View {
        /// Sets the style attribute from typed CSS declarations, written with the `.css` chain.
        public func style<Declarations: __CSSDeclared>(
            _ declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> SVG._Attributes<Self> {
            attribute("style", declarations(HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration.description).joined(separator: ";"))
        }
    }
#endif
