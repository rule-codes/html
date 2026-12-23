#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Linked: Sendable, Hashable {
            public var heads: [String]
            public var numbers: Set<Int>
            public var rows: [HTML.Site.Linked.Row]

            public init(_ heads: [String], numbers: Set<Int> = [], rows: [HTML.Site.Linked.Row]) {
                self.heads = heads
                self.numbers = numbers
                self.rows = rows
            }
        }
    }

    extension HTML.Site.Linked: HTML.View {
        public var body: some HTML.View {
            HTML.Site.Table(heads, numbers: numbers) {
                rows.map { row in
                    HTML.tr {
                        row.cells.indices.map { index in
                            HTML.Site.Cell(index < heads.count ? heads[index] : "") {
                                if let address = row.address, index == 0 {
                                    HTML.a(href: .init(value: address)) { row.cells[index] }
                                } else {
                                    row.cells[index]
                                }
                            }
                            .attribute("class", numbers.contains(index) ? HTML.Site.Class.number.rawValue : nil)
                        }
                    }
                }
            }
        }
    }
#endif
