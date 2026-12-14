#if Site
    public import HTML_CSS

    extension HTML.Site.Scroller {
        public enum Layout: Sendable, Hashable {
            case row
            case grid
        }
    }
#endif
