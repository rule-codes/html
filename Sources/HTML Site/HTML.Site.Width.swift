#if Site
    public import HTML_CSS

    extension HTML.Site {
        /// How wide a page's column is: a column for reading, or a wider one for tables.
        public enum Width: Sendable, Hashable {
            case text
            case wide
        }
    }
#endif
