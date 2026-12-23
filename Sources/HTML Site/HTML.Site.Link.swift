#if Site
    import CSS
    public import Cardinal

    extension HTML.Site {
        public struct Link: Sendable, Hashable {
            public var label: String
            public var address: String
            public var count: Cardinal?

            public init(_ label: String, to address: String, count: Cardinal? = nil) {
                self.label = label
                self.address = address
                self.count = count
            }
        }
    }
#endif
