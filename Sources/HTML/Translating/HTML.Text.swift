import HTML_Rendering

#if TRANSLATING
    public import Translating
    import Translating_Dependencies

    extension HTML.Text {
        public init(_ translatedString: TranslatedString) {
            self = .init("\(translatedString)")
        }
    }
#endif
