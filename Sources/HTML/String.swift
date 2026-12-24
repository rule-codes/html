import WHATWG_HTML

extension String {
    public init(_ atRule: HTML.Style.Rule.At) {
        self = atRule.rawValue
    }
}

extension String {
    public init(_ pseudo: HTML.Pseudo) {
        self = pseudo.rawValue
    }
}

extension String {
    public init(_ selector: HTML.Selector) {
        self = selector.rawValue
    }
}
