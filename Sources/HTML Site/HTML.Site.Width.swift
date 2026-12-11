#if Site
    public import HTML_CSS

    extension HTML.Site {
        public enum Width: Sendable, Hashable {
            case text
            case wide
        }
    }
#endif
