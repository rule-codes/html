#if CSS
    public import CSS

    extension HTML.Site.Sheet {
        public static let ring: W3C.CSS.BoxShadow = .shadow(
            .init(offsetX: .px(0), offsetY: .px(0), blurRadius: .px(0), spreadRadius: .px(2), color: .variable(HTML.Theme.Variable.focus))
        )

        public static func mixed(_ first: W3C.CSS.Color, _ share: Double, _ second: W3C.CSS.Color) -> W3C.CSS.Color {
            .mix(.rectangular(.srgb), first, second, 100 - share)
        }

        public static func face(
            _ weight: Int,
            _ size: W3C.CSS.LengthPercentage,
            _ family: W3C.CSS.Variable<W3C.CSS.FontFamily>,
            line: W3C.CSS.LineHeight? = nil
        ) -> W3C.CSS.Font {
            .style(nil, nil, .number(weight), .family(.variable(family)), .lengthPercentage(size), line)
        }
    }
#endif
