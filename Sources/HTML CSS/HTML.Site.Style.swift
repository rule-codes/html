#if CSS
    public import CSS

    extension HTML.Site {
        /// The site's style sheet: a file the page links to, or text the page holds.
        public enum Style: Sendable, Hashable {
            case link(String)
            case inline(String)
        }
    }
#endif
