import HTML
import W3C_CSS

struct Declared: W3C.CSS.Property, W3C.CSS.GlobalConvertible {
    static var property: String { "" }
    let name: String
    let value: String

    init(_ name: String, _ value: String) {
        self.name = name
        self.value = value
    }

    static func global(_ global: W3C.CSS.Global) -> Self {
        Self("", global.description)
    }

    var description: String {
        value
    }

    var declaration: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(name), value: value)
    }
}

extension HTML.View {
    func inline(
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
