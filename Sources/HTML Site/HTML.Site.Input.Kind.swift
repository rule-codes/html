#if Site
    import CSS
    public import HTML

    extension HTML.Site.Input {
        public enum Kind: Sendable, Hashable {
            case text
            case name
            case email
            case code
            case recovery
            case day
            case handle
            case secret
            case paragraph(limit: Int)
        }
    }
#endif
