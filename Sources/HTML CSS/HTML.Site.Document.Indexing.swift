#if CSS
    public import CSS

    extension HTML.Site.Document {
        /// Whether a search engine may index the page: `index`, or `noindex`, which the page's head
        /// says with `<meta name="robots" content="noindex">`.
        public enum Indexing: Sendable, Hashable {
            case index
            case noindex
        }
    }
#endif
