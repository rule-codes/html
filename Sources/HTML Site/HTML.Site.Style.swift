#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public enum Style: Sendable, Hashable {
            case link(String)
            case inline(String)
        }
    }
#endif
