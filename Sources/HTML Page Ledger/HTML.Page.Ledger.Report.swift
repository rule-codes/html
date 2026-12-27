#if Ledger
    public import HTML
    public import HTML_Page
    public import Time

    extension HTML.Page.Ledger {
        public struct Report: Sendable, Hashable {
            public let measures: [Measure]
            public let problems: [Problem]
        }
    }

    extension HTML.Page.Ledger.Report {
        public init(_ site: HTML.Page.Ledger.Site, against ledgers: [HTML.Page.Ledger], at now: Time.Instant) {
            let books = HTML.Page.Ledger.Books(site, ledgers)
            let styles = site.text(site.style).map { HTML.Page.Ledger.Style($0).faults(site.pairs) } ?? [.missing(site.style)]
            let security = HTML.Page.Ledger.Security.fault(site.text("/.well-known/security.txt"), at: now)
            let feeds = site.files.lazy.filter { $0.key.name == "appcast.xml" }.sorted { $0.key < $1.key }
                .compactMap { HTML.Page.Ledger.Feed.fault($0.key, String(decoding: $0.value, as: UTF8.self), in: site) }
            self.init(
                measures: books.measures,
                problems: books.problems + styles.map { .style($0) } + (security.map { [.security($0)] } ?? [])
                    + feeds.map { .feed($0) }
            )
        }
    }

    extension HTML.Page.Ledger.Report: CustomStringConvertible {
        public var description: String {
            (measures.map(\.description) + problems.map { "FAIL \($0)" }).joined(separator: "\n")
        }
    }
#endif
