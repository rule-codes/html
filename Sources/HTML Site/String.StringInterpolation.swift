#if Site
    import ECMA_262
    import WHATWG_HTML_Render

    extension String.StringInterpolation {
        public mutating func appendInterpolation(html value: some HTML.View) {
            let bytes = ContiguousArray(value)
            let htmlString: String = String(decoding: bytes, as: UTF8.self)
            appendLiteral(String(ECMA.`262`.Template.Literal(htmlString)))
        }
    }
#endif
