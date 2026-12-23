#if Site
    import CSS
    public import HTML

    extension HTML.Site.Entry {
        public enum Level: Sendable, Hashable {
            case second
            case third
        }
    }
#endif
