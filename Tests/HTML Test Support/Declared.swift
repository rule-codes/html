public struct Declared: W3C.CSS.Property, W3C.CSS.GlobalConvertible {
    public static var property: String { "" }
    public let name: String
    public let value: String

    public init(_ name: String, _ value: String) {
        self.name = name
        self.value = value
    }

    public static func global(_ global: W3C.CSS.Global) -> Self {
        Self("", global.description)
    }

    public var description: String {
        value
    }

    public var declaration: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(name), value: value)
    }
}

extension HTML.View {
    public func inline(
        style property: String,
        _ value: String,
        atRule: HTML.Style.Rule.At? = nil,
        selector: HTML.Selector? = nil,
        pseudo: HTML.Pseudo? = nil
    ) -> HTML.Styled<Self, Declared> {
        HTML.Styled(
            self,
            Declared(property, value),
            atRule: atRule,
            selector: selector,
            pseudo: pseudo
        )
    }
}
