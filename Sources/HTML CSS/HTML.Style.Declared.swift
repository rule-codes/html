#if CSS
    public import HTML

    extension HTML.Style {
        @frozen public struct Declared: Hashable {
            public let declaration: W3C.CSS.Declaration
            public let atRule: HTML.Style.Rule.At?
            public let selector: HTML.Selector?
            public let pseudo: HTML.Pseudo?

            public init(
                _ declaration: W3C.CSS.Declaration,
                atRule: HTML.Style.Rule.At? = nil,
                selector: HTML.Selector? = nil,
                pseudo: HTML.Pseudo? = nil
            ) {
                self.declaration = declaration
                self.atRule = atRule
                self.selector = selector
                self.pseudo = pseudo
            }
        }
    }

    extension HTML.Style.Declared {

        public var isContextFree: Bool { atRule == nil && selector == nil && pseudo == nil }
    }
#endif
