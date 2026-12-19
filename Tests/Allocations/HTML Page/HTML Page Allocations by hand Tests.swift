#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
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
            Self.record("WHATWG.HTML.Page.Anchor.init(href:text:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Page.Anchor(href: .init("/terms"), text: "Terms"))
            }
            Self.record("WHATWG.HTML.Page.Link.init(rel:href:size:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Page.Link(rel: "icon", href: .init("/icon.png")))
            }
            Self.record("WHATWG.HTML.Page.init(title:meta:links:anchors:data:text:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Page(title: "Terms"))
            }
        }

        @Test
        func `A page read from its markup`() {
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.init(_:)", expected: 40) {
                Benchmark.consume(WHATWG.HTML.Page(Self.byHandMarkup))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.collapsed(_:)", expected: 3) {
                Benchmark.consume(WHATWG.HTML.Page.collapsed("  Terms \n of  use "))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.decoded(_:)", expected: 8) {
                Benchmark.consume(WHATWG.HTML.Page.decoded("Terms &amp; use"))
            }
        }

        @Test
        func `Addresses of a page`() {
            let page = WHATWG.HTML.Page(Self.byHandMarkup)
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.resolved(_:at:)", expected: 5) {
                Benchmark.consume(WHATWG.HTML.Page.resolved(.init("/terms"), at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.icon(_:at:)", expected: 11) {
                Benchmark.consume(WHATWG.HTML.Page.icon(page, at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.link(_:saying:at:)", expected: 9) {
                Benchmark.consume(WHATWG.HTML.Page.link(page, saying: ["Terms"], at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.icon(at:)", expected: 11) {
                Benchmark.consume(page.icon(at: Self.byHandBase))
            }
            // CEILING: the strings, tokens and URLs it reads and builds.
            Self.record("WHATWG.HTML.Page.link(saying:at:)", expected: 9) {
                Benchmark.consume(page.link(saying: ["Terms"], at: Self.byHandBase))
            }
        }
    }
#endif
