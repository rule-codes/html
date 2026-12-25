#if Site
    public import CSS
    import HTML
    import Product_Macro

    extension HTML.Theme.Palette {
        @Memberwise
        public struct Syntax: Sendable, Hashable {
            public var keyword: CSS.Color
            public var string: CSS.Color
            public var number: CSS.Color
            public var comment: CSS.Color
            public var declaration: CSS.Color
            public var type: CSS.Color
            public var member: CSS.Color
        }
    }

    extension HTML.Theme.Palette.Syntax {
        public static let xcode = Self(
            keyword: .init(light: .hex("9b2393"), dark: .hex("ff7ab2")),
            string: .init(light: .hex("c41a16"), dark: .hex("ff8170")),
            number: .init(light: .hex("1c00cf"), dark: .hex("d9c97c")),
            comment: .init(light: .hex("5d6c79"), dark: .hex("7f8c98")),
            declaration: .init(light: .hex("0f68a0"), dark: .hex("4eb0cc")),
            type: .init(light: .hex("3900a0"), dark: .hex("d0a8ff")),
            member: .init(light: .hex("6c36a9"), dark: .hex("a167e6"))
        )
    }
#endif
