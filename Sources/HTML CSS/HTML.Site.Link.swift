#if CSS
    import CSS

    extension HTML.Site {
        /// A way to another page: what the link says, where it leads and, where it leads to a list, how many
        /// that list holds.
        public struct Link: Sendable, Hashable {
            public var label: String
            public var address: String
            public var count: Int?

            public init(_ label: String, to address: String, count: Int? = nil) {
                self.label = label
                self.address = address
                self.count = count
            }
        }
    }
#endif
