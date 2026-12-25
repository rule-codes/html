#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger.Style {
        public enum Fault: Sendable, Hashable {
            case missing(HTML.Page.Ledger.Path)
            case contrast(Scheme, Pair, Contrast)
            case motion(Motion)
        }
    }

    extension HTML.Page.Ledger.Style.Fault: CustomStringConvertible {
        public var description: String {
            switch self {
            case .missing(let path):
                "\(path): not built"

            case .contrast(let scheme, let pair, let contrast):
                "style: \(scheme) \(pair) contrasts \(contrast), under 4.5"

            case .motion(let motion):
                "style: \(motion.rawValue) outside @media (prefers-reduced-motion: no-preference)"
            }
        }
    }
#endif
