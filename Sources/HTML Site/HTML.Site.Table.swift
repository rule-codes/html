#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Table<Rows: HTML.View> {
            public let heads: [String]
            public let numbers: Set<Int>
            public let rows: Rows

            public init(_ heads: [String], numbers: Set<Int> = [], @HTML.Builder rows: () -> Rows) {
                self.heads = heads
                self.numbers = numbers
                self.rows = rows()
            }
        }
    }

    extension HTML.Site.Table: Sendable where Rows: Sendable {}

    extension HTML.Site.Table: HTML.View {
        public var body: some HTML.View {
            HTML.table {
                HTML.thead {
                    HTML.tr {
                        heads.enumerated().map { index, head in
                            HTML.th { head }
                                .attribute("scope", "col")
                                .attribute("class", numbers.contains(index) ? HTML.Site.Class.number.rawValue : nil)
                        }
                    }
                }
                HTML.tbody { rows }
            }
            .class(HTML.Site.Class.table)
        }
    }

    extension HTML.Site.Table: Swift.Equatable where Rows: Swift.Equatable {}
    extension HTML.Site.Table: Swift.Hashable where Rows: Swift.Hashable {}
#endif
