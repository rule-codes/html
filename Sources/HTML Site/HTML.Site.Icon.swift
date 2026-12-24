#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Icon: Sendable, Hashable {
            public var address: String
            public var type: String?

            public init(_ address: String, type: String? = nil) {
                self.address = address
                self.type = type
            }
        }
    }
#endif
