#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A list of things to look after, one row each: an account, a maker, a report, a delivery.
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
