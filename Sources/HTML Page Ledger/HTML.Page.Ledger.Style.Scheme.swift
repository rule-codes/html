#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger.Style {
        public enum Scheme: String, Sendable, Hashable, CaseIterable {
            case light
            case dark
        }
    }
#endif
