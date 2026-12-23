#if Site
    import CSS
    public import HTML

    extension HTML.Site.Input {
        public enum Requirement: Sendable, Hashable {
            case required
            case optional
        }
    }
#endif
