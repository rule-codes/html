import HTML_Rendering

#if TRANSLATING
    public import Translating
    import Translating_Dependencies

    extension HTML.Text {
        public init(_ text: Translating.Text) {
            self = .init("\(text)")
        }
    }
#endif
