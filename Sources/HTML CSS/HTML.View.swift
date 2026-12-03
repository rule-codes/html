#if CSS
    public import CSS
    import CSS_Theming
    import HTML_Rendering

    extension HTML.View {
        /// Sets the style attribute from typed CSS declarations, written with the `.css` chain.
        ///
        /// Use it for a value known only when the page is made, such as a size or a colour from data;
        /// a fixed look belongs in a stylesheet rule.
        @discardableResult
        public func style<Declarations: __CSSDeclared>(
            _ declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> HTML._Attributes<Self> {
            attribute("style", declarations(HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration.description).joined(separator: ";"))
        }
    }

    extension HTML.View {

        public func gradient(
            bottom: DarkModeColor,
            top: DarkModeColor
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
            bottom: DarkModeColor,
            middle: DarkModeColor,
            top: DarkModeColor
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
