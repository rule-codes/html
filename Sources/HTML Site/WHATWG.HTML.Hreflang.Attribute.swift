#if Site
    public import HTML
    public import IETF_BCP_47
    import WHATWG_HTML

    extension WHATWG.HTML.Hreflang.Attribute {
        public init(language: IETF.BCP.`47`.Tag) {
            self = .init(value: language.value)
        }
    }
#endif
