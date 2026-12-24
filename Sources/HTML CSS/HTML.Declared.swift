#if CSS
    public import HTML
    import W3C_CSS

    extension HTML {

        public protocol Declared {
            var declared: [HTML.Style.Declared] { get }
        }
    }

    extension HTML.Empty: HTML.Declared {
        public var declared: [HTML.Style.Declared] { [] }
    }

    extension HTML.Styled: HTML.Declared where Content: HTML.Declared {
        public var declared: [HTML.Style.Declared] {
            content.value.declared
                + (property.map {
                    [HTML.Style.Declared($0.declaration, atRule: atRule, selector: selector, pseudo: pseudo)]
                } ?? [])
        }
    }

    extension HTML.CSS: HTML.Declared where Base: HTML.Declared {
        public var declared: [HTML.Style.Declared] { base.declared }
    }
#endif
