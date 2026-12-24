#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import HTML_Page
    import Ordinal
    import Testing
    import WHATWG_HTML
    import WHATWG_URL

    extension Allocations {
        static let byHandBase = WHATWG.URL(parsing: "https://example.com/app")!
        static let byHandMarkup = #"<title>Terms</title><link rel="icon" href="/icon.png" sizes="32x32"><a href="/terms">Terms</a>"#

        @Test
        func `A page's parts`() {
            Self.record("HTML.Page.Anchor.init(href:text:)", expected: 0) {
                Benchmark.consume(HTML.Page.Anchor(href: .init("/terms"), text: "Terms"))
            }
            Self.record("HTML.Page.Link.init(rel:href:size:)", expected: 0) {
                Benchmark.consume(HTML.Page.Link(rel: "icon", href: .init("/icon.png")))
            }
            Self.record("HTML.Page.init(title:meta:links:anchors:data:text:)", expected: 0) {
                Benchmark.consume(HTML.Page(title: "Terms"))
            }
        }

        @Test
        func `A page read from its markup`() {
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.init(_:)", expected: 40) {
                Benchmark.consume(HTML.Page(Self.byHandMarkup))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.collapsed(_:)", expected: 3) {
                Benchmark.consume(HTML.Page.collapsed("  Terms \n of  use "))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.decoded(_:)", expected: 8) {
                Benchmark.consume(HTML.Page.decoded("Terms &amp; use"))
            }
        }

        @Test
        func `Addresses of a page`() {
            let page = HTML.Page(Self.byHandMarkup)
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.resolved(_:at:)", expected: 5) {
                Benchmark.consume(HTML.Page.resolved(.init("/terms"), at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.icon(_:at:)", expected: 11) {
                Benchmark.consume(HTML.Page.icon(page, at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.link(_:saying:at:)", expected: 9) {
                Benchmark.consume(HTML.Page.link(page, saying: ["Terms"], at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.icon(at:)", expected: 11) {
                Benchmark.consume(page.icon(at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("HTML.Page.link(saying:at:)", expected: 9) {
                Benchmark.consume(page.link(saying: ["Terms"], at: Self.byHandBase))
            }
        }
    }
#endif
