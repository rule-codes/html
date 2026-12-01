#if SVG
    import Byte
    public import HTML_Rendering
    public import HTML_Standard
    import RFC_4648
    public import SVG
    import SVG_Rendering
    import SVG_Standard
    import WHATWG_Form_URL_Encoded
    import WHATWG_HTML_Elements
    import WHATWG_HTML_MediaAttributes

    /// An SVG drawing placed inside an HTML page.
    ///
    /// A value, not a view the renderer caches: the drawing is rendered once, when the value is
    /// made, and the value keeps the bytes. A drawing kept in a constant then costs nothing more
    /// each time a page shows it, and two values are equal when they put the same bytes in a page.
    /// The page's rendering configuration does not reach the drawing: SVG text has one form.
    extension HTML {
        public struct Drawing: HTML.View, Sendable, Hashable {
            private let bytes: [Byte]

            public init<Content: SVG.View>(@SVG.Builder _ content: () -> Content) {
                self.bytes = [Byte](content())
            }

            public init<Content: SVG.View>(_ content: Content) {
                self.bytes = [Byte](content)
            }
        }
    }

    extension HTML.Drawing {
        public var body: some HTML.View {
            HTML.Raw(bytes)
        }
    }

    extension HTML.Image.Element {
        public init<Content: SVG.View>(
            svg: Content,
            alt: HTML.Alt.Attribute?,
            encoding: HTML.Image.Encoding = .base64,
            loading: HTML.Loading.Attribute? = .eager
        ) {
            var src: HTML.Src.Attribute {
                switch encoding {
                case .percent:
                    return
                        "data:image/svg+xml;charset=utf-8,\(WHATWG.Form_URL_Encoded.PercentEncoding.encode(String(svg), space: .percentEscaped))"

                case .base64:
                    return "data:image/svg+xml;base64,\([Byte](svg).base64.encoded())"
                }
            }

            self = .init(
                src: src,
                alt: alt,
                loading: loading
            )
        }
    }
#endif
