#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger.Style {
        public enum Motion: String, Sendable, Hashable, CaseIterable {
            case animation
            case transition
            case scroll = "scroll-behavior"
            case view = "view-transition"
        }
    }
#endif
