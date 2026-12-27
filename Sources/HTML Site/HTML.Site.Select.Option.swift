#if Site
    import CSS
    public import HTML

    extension HTML.Site.Select {
        public struct Option: Sendable, Hashable {
            public var value: String
            public var label: String

            public init(_ label: String, value: String) {
                self.value = value
                self.label = label
            }
        }
    }
#endif
