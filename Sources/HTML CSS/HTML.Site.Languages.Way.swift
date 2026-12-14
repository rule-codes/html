#if CSS
    import CSS
    public import HTML
    public import IETF_RFC_5646

    extension HTML.Site.Languages {
        public struct Way: Sendable, Hashable {
            public var label: String
            public var address: String
            public var language: IETF.RFC.`5646`.Tag

            public init(_ label: String, to address: String, in language: IETF.RFC.`5646`.Tag) {
                self.label = label
                self.address = address
                self.language = language
            }
        }
    }
#endif
