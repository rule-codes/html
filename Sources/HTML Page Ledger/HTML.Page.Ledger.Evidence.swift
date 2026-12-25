#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public enum Evidence: Sendable, Hashable {
            case unasked
            case asked(except: [String])
        }
    }
#endif
