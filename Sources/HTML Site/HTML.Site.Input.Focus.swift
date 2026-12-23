#if Site
    import CSS
    public import HTML

    extension HTML.Site.Input {
        public enum Focus: Sendable, Hashable {
            case taken
            case waiting
        }
    }
#endif
