#if Site
    public import HTML

    extension HTML.Site.Gallery {
        public struct Counts: Sendable, Hashable {
            public let entries: [Entry]

            public init(_ entries: [Entry]) {
                self.entries = entries
            }
        }
    }

    extension HTML.Site.Gallery.Counts: HTML.View {
        public var body: some HTML.View {
            HTML.dl { entries.map { entry in entry } }.class(HTML.Site.Class.counts)
        }
    }
#endif
