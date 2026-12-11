#if Site
    public import HTML_CSS

    extension HTML.Site {
        public enum Person: Sendable, Hashable {
            case guest(entrance: HTML.Site.Link)
            case member(Member)
        }
    }
#endif
