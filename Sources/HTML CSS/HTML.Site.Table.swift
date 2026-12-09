#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A table of data: one head per column and the rows the builder gives. On a narrow screen
        /// each row becomes a block, and each `HTML.Site.Cell` says its column's head itself.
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
                        heads.indices.map { index in
                            HTML.th { heads[index] }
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
#endif
