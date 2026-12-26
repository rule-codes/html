#if Site
    public import HTML

    extension HTML.Site.Gallery.Counts {
        public struct Entry: Sendable, Hashable {
            public let value: String
            public let label: String

            public init(_ value: String, _ label: String) {
                self.value = value
                self.label = label
            }
        }
    }

    extension HTML.Site.Gallery.Counts.Entry: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.dt { label }
                HTML.dd { value }
            }
        }
    }
#endif
