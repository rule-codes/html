import WHATWG_HTML

extension HTML.Style.Rule {

    public struct Context: Sendable, Hashable {

        public let enclosing: HTML.Style.Rule.At?

        public let selector: HTML.Selector?

        public let pseudo: HTML.Pseudo?

        public init(
            atRule: HTML.Style.Rule.At? = nil,
            selector: HTML.Selector? = nil,
            pseudo: HTML.Pseudo? = nil
        ) {
            self.enclosing = atRule
            self.selector = selector
            self.pseudo = pseudo
        }

        public init(media: HTML.Style.Rule.At.Media?) {
            self.enclosing = media
            self.selector = nil
            self.pseudo = nil
        }

        public init(pseudo: HTML.Pseudo?) {
            self.enclosing = nil
            self.selector = nil
            self.pseudo = pseudo
        }

        public init(selector: HTML.Selector?) {
            self.enclosing = nil
            self.selector = selector
            self.pseudo = nil
        }
    }
}

extension HTML.Style.Rule.Context {

    public static let `default` = Self(atRule: nil, selector: nil, pseudo: nil)

    @TaskLocal public static var current: Self = .default
}

extension HTML.Style.Rule.Context {

    public func scoped<Result>(_ body: () -> Result) -> Result {
        Self.$current.withValue(self, operation: body)
    }
}

extension HTML.Style.Rule.Context {

    public func merging(with other: Self) -> Self {
        Self(
            atRule: self.enclosing.map { $0.joined(with: other.enclosing) } ?? other.enclosing,
            selector: other.selector ?? self.selector,
            pseudo: combinePseudo(self.pseudo, other.pseudo)
        )
    }

    private func combinePseudo(_ lhs: HTML.Pseudo?, _ rhs: HTML.Pseudo?) -> HTML.Pseudo? {
        switch (lhs, rhs) {
        case (nil, nil): return nil
        case (let p?, nil): return p
        case (nil, let p?): return p
        case (let l?, let r?): return l + r
        }
    }
}
