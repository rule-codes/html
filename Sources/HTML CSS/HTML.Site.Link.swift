#if CSS
    import CSS

    extension HTML.Site {
        /// A way to another page: what the link says and where it leads.
        public struct Link: Sendable, Hashable {
            public var label: String
            public var address: String

            public init(_ label: String, to address: String) {
                self.label = label
                self.address = address
            }
        }
    }
#endif
