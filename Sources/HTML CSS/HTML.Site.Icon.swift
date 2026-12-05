#if CSS
    public import CSS

    extension HTML.Site {
        /// The site's icon: its address and, where the address does not say, its media type.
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
