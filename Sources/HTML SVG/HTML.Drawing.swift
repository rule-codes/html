#if SVG
    import Byte
    public import WHATWG_HTML_Render
    public import HTML
    import IETF_RFC_4648
    public import SVG
    import SVG_Render
    import W3C_SVG
    import WHATWG_URL_Form_Encoding
    import WHATWG_HTML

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
