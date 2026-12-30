#if CSS
    public import CSS
    import CSS_Theming
    public import HTML

    extension HTML.View {
        @discardableResult
        public func style<Declarations: HTML.Declared>(
            _ declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> HTML._Attributes<Self> {
            attribute("style", declarations(HTML.Empty().css).declared.filter { $0.isContextFree }.map { $0.declaration.description }.joined(separator: ";"))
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

    extension HTML.View {

        @discardableResult
        public func inlineStyle<PropertyType: W3C.CSS.Property>(
            _: PropertyType.Type,
            _ global: W3C.CSS.Global
        ) -> HTML.Styled<Self, HTML.Style.Global<PropertyType>> {
            let wrapper = HTML.Style.Global<PropertyType>(global)
            return self.inline(style: wrapper)
        }
    }

    extension HTML.View {

        @inlinable
        public var css: HTML.CSS<Self> {
            HTML.CSS(base: self)
        }
    }
#endif
