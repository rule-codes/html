#if SVG
    public import HTML_Standard

    extension HTML.Image {
        /// How an image element writes an SVG drawing into its `data:` URL.
        public enum Encoding: Sendable, Hashable {
            /// Base64, the shorter form for most drawings.
            case base64

            /// Percent-encoded UTF-8 text, which stays readable in the page.
            case percent
        }
    }
#endif
