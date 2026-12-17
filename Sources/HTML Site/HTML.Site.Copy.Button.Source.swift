#if Site
    public import HTML_CSS

    extension HTML.Site.Copy.Button {
        public enum Source: Sendable, Hashable {
            case text(String)
            case input(id: String)
        }
    }
#endif
