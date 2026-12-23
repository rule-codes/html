#if Site
    import CSS
    public import HTML

    extension HTML.Site.Form {
        public enum Method: String, Sendable, Hashable {
            case get
            case post
        }
    }
#endif
