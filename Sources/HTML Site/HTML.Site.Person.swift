#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// Who a page is drawn for, as its header shows it: a guest with the way to sign in, or a
        /// member with a name, the way to the account and the way out.
        public enum Person: Sendable, Hashable {
            case guest(entrance: HTML.Site.Link)
            case member(Member)
        }
    }
#endif
