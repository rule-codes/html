#if CSS
    public import HTML
    public import W3C_CSS

    extension HTML.Style {

        @frozen
        public struct Global<PropertyType: W3C.CSS.Property>: W3C.CSS.Property {
            public let global: W3C.CSS.Global

            public init(_ global: W3C.CSS.Global) {
                self.global = global
            }
        }
    }

    extension HTML.Style.Global {

        public static var property: String {
            PropertyType.property
        }

        public var description: String {
            global.description
        }

        public static func global(_ global: W3C.CSS.Global) -> Self {
            Self(global)
        }
    }
#endif
