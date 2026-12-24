#if CSS
    public import HTML
    public import W3C_CSS

    extension HTML.Style {

        @frozen
        public struct Raw<PropertyType: W3C.CSS.Property>: W3C.CSS.Property {
            public let value: String

            public init(_ value: String) {
                self.value = value
            }
        }
    }

    extension HTML.Style.Raw {

        public static var property: String {
            PropertyType.property
        }

        public var description: String {
            value
        }

        public static func global(_ global: W3C.CSS.Global) -> Self {
            Self(global.description)
        }
    }
#endif
