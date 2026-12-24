#if Site
    import CSS
    public import HTML

    extension HTML.Site.Document {
        public enum Indexing: Sendable, Hashable {
            case index
            case noindex
        }
    }
#endif
