#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger.Feed {
        public enum Fault: Sendable, Hashable {
            case unreadable(HTML.Page.Ledger.Path, String)
            case unbuilt(HTML.Page.Ledger.Path, newest: HTML.Page.Ledger.Path)
            case missing(HTML.Page.Ledger.Path)
            case stale(HTML.Page.Ledger.Path, newest: HTML.Page.Ledger.Path)
        }
    }

    extension HTML.Page.Ledger.Feed.Fault: CustomStringConvertible {
        public var description: String {
            switch self {
            case .unreadable(let feed, let reason): "\(feed): not well-formed XML: \(reason)"
            case .unbuilt(let feed, let newest): "\(feed): its newest item names \(newest), which is not built"
            case .missing(let latest): "\(latest): missing, though the feed beside it offers a release"
            case .stale(let latest, let newest): "\(latest): differs from \(newest), the feed's newest"
            }
        }
    }
#endif
