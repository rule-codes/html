#if Markdown
    extension Markdown.HTML {
        public enum Trust: Sendable, Hashable {
            case untrusted
            case trusted
        }
    }
#endif
