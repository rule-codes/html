#if Site
    import CSS
    public import HTML

    extension HTML.Site.Notice {
        public enum Kind: Sendable, Hashable {
            case done
            case problem
        }
    }
#endif
