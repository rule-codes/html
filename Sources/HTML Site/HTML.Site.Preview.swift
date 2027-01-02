#if Site
    public import IETF_RFC_3986

    extension HTML.Site {
        public struct Preview: Sendable, Hashable {
            public var address: IETF.RFC.`3986`.URI
            public var description: String?
            public var canonical: Bool
            /// The picture a service shows with a link to the page.
            public var image: IETF.RFC.`3986`.URI?

            public init(_ address: IETF.RFC.`3986`.URI, description: String? = nil, canonical: Bool = false, image: IETF.RFC.`3986`.URI? = nil) {
                self.address = address
                self.description = description
                self.canonical = canonical
                self.image = image
            }
        }
    }
#endif
