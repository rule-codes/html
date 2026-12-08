#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Sidebar.Row {
        /// The row as the sidebar shows it. It is marked as the place the reader is in when its address is
        /// `current`, or when the row says so itself.
        public struct View: Sendable {
            public let row: HTML.Site.Sidebar.Row
            public let current: Bool

            public init(_ row: HTML.Site.Sidebar.Row, current: String? = nil) {
                self.row = row
                self.current = row.on || row.link.address == current
            }
        }
    }

    extension HTML.Site.Sidebar.Row.View {
        var classes: [HTML.Class.Name] {
            [HTML.Site.Class.row] + (current ? [HTML.Site.Class.on] : []) + (row.railed ? [HTML.Site.Class.trail] : [])
        }
    }

    extension HTML.Site.Sidebar.Row.View: HTML.View {
        public var body: some HTML.View {
            HTML.a(href: .init(value: row.link.address)) {
                row.glyph
                HTML.span {
                    row.link.label
                    if let keys = row.keys {
                        HTML.kbd { keys }
                    }
                }
            }
            .class(classes)
            .attribute("aria-current", current ? "page" : nil)
            .attribute(row.hook ?? "data-site-row", row.hook == nil ? nil : "")
        }
    }
#endif
