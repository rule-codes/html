#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Listing<Rows: HTML.View> {
            public let rows: Rows

            public init(@HTML.Builder rows: () -> Rows) {
                self.rows = rows()
            }
        }
    }

    extension HTML.Site.Listing: Sendable where Rows: Sendable {}

    extension HTML.Site.Listing: HTML.View {
        public var body: some HTML.View {
            HTML.ul { rows }.class(HTML.Site.Class.listing)
        }
    }
#endif
