#if Site
    import CSS
    public import HTML

    extension HTML.Site.Choices {
        public struct Option: Sendable, Hashable {
            public var label: String
            public var address: String
            public var chosen: Bool

            public init(_ label: String, to address: String, chosen: Bool = false) {
                self.label = label
                self.address = address
                self.chosen = chosen
            }
        }
    }
#endif
