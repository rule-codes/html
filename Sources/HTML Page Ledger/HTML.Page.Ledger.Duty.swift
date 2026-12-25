#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public struct Duty: Sendable, Hashable {
            public var id: String
            public var law: String
            public var scope: Scope
            public var says: [Wording]

            public init(id: String, law: String, scope: Scope, says: [Wording]) {
                self.id = id
                self.law = law
                self.scope = scope
                self.says = says
            }
        }
    }
#endif
