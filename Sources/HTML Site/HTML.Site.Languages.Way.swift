#if Site
    import CSS
    public import HTML
    public import IETF_BCP_47

    extension HTML.Site.Languages {
        public struct Way: Sendable, Hashable {
            public var label: String
            public var address: String
            public var language: IETF.BCP.`47`.Tag

            public init(_ label: String, to address: String, in language: IETF.BCP.`47`.Tag) {
                self.label = label
                self.address = address
                self.language = language
            }
        }
    }
#endif
