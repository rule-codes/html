#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Bar {
        public struct View: Sendable {
            public let bar: HTML.Site.Bar

            public init(_ bar: HTML.Site.Bar) {
                self.bar = bar
            }
        }
    }

    extension HTML.Site.Bar.View: HTML.View {
        public var body: some HTML.View {
            HTML.Site.Bar.Strip(open: bar.open) {
                HTML.a(href: .init(value: bar.mark.address)) { bar.mark.label }
                    .class(HTML.Site.Class.mark)
            } trailing: {
                if let trailing = bar.trailing {
                    HTML.a(href: .init(value: trailing.address)) { trailing.label }
                        .class(HTML.Site.Class.pill)
                }
            }
        }
    }

    extension HTML.Site.Bar.View: Swift.Equatable {}
    extension HTML.Site.Bar.View: Swift.Hashable {}
#endif
