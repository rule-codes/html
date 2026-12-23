#if CSS
    public import CSS
    import CSS_Theming
    import WHATWG_HTML_Render

    extension HTML.View {
        @discardableResult
        public func style<Declarations: W3C.CSS.HTML.Render.Declared>(
            _ declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> HTML._Attributes<Self> {
            attribute("style", declarations(HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration.description).joined(separator: ";"))
        }
    }

    extension HTML.View {

        public func gradient(
            bottom: CSS.Color,
            top: CSS.Color
        ) -> some HTML.View {
            self
                .css
                .inlineStyle(
                    "background",
                    "linear-gradient(0deg, \(bottom.light.description) 0%, \(top.light.description) 100%);"
                )
                .dark {
                    $0.inlineStyle(
                        "background",
                        "linear-gradient(0deg, \(bottom.dark.description) 0%, \(top.dark.description) 100%);"
                    )
                }
        }

        public func gradient(
            bottom: CSS.Color,
            middle: CSS.Color,
            top: CSS.Color
        ) -> some HTML.View {
            self
                .css
                .inlineStyle(
                    "background",
                    "linear-gradient(0deg, \(bottom.light.description) 0%, \(middle.light.description) 50%, \(top.light.description) 100%);"
                )
                .dark {
                    $0.inlineStyle(
                        "background",
                        "linear-gradient(0deg, \(bottom.dark.description) 0%, \(middle.dark.description) 50%, \(top.dark.description) 100%);"
                    )
                }
        }
    }
#endif
