#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public enum Problem: Sendable, Hashable {
            case page(Path, Fault)
            case style(Style.Fault)
            case security(Security.Fault)
            case feed(Feed.Fault)
        }
    }

    extension HTML.Page.Ledger.Problem: CustomStringConvertible {
        public var description: String {
            switch self {
            case .page(let path, let fault): "\(path): \(fault)"
            case .style(let fault): fault.description
            case .security(let fault): fault.description
            case .feed(let fault): fault.description
            }
        }
    }
#endif
