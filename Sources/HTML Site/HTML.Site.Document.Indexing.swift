#if Site
    import CSS

    extension HTML.Site.Document {
        public enum Indexing: Sendable, Hashable {
            case index
            case noindex
        }
    }
#endif
