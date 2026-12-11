#if CSS
    import CSS

    extension HTML.Site {
        public enum Style: Sendable, Hashable {
            case link(String)
            case inline(String)
        }
    }
#endif
