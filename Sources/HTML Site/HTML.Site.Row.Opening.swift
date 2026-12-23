#if Site
    import CSS
    public import HTML

    extension HTML.Site.Row {
        public enum Opening: Sendable, Hashable {
            case shown
            case folded(group: String)
        }
    }
#endif
