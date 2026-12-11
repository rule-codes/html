#if SVG
    public import HTML

    extension HTML.Image {
        public enum Encoding: Sendable, Hashable {
            case base64

            case percent
        }
    }
#endif
