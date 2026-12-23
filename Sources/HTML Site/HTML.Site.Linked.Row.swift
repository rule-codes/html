#if Site
    import CSS
    public import HTML

    extension HTML.Site.Linked {
        public struct Row: Sendable, Hashable {
            public var cells: [String]
            public var address: String?

            public init(_ cells: [String], to address: String? = nil) {
                self.cells = cells
                self.address = address
            }
        }
    }
#endif
