#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger.Duty {
        public enum Scope: Sendable, Hashable {
            case every
            case page(HTML.Page.Ledger.Path)
        }
    }

    extension HTML.Page.Ledger.Duty.Scope {
        init(_ text: String) {
            self = text == "*" ? .every : .page(HTML.Page.Ledger.Path(text))
        }
    }
#endif
