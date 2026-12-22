#if Markdown
    extension Markdown.HTML.Render.Diagnostic.Icon {
        public enum Kind: Sendable {
            case error
            case failure
            case warning
        }
    }
#endif
