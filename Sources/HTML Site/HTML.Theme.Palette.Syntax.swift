#if Site
    public import CSS
    import HTML

    extension HTML.Theme.Palette {
        public struct Syntax: Sendable, Hashable {
            public var keyword: CSS.Color
            public var string: CSS.Color
            public var number: CSS.Color
            public var comment: CSS.Color
            public var declaration: CSS.Color
            public var type: CSS.Color
            public var member: CSS.Color

            public init(
                keyword: CSS.Color,
                string: CSS.Color,
                number: CSS.Color,
                comment: CSS.Color,
                declaration: CSS.Color,
                type: CSS.Color,
                member: CSS.Color
            ) {
                self.keyword = keyword
                self.string = string
                self.number = number
                self.comment = comment
                self.declaration = declaration
                self.type = type
                self.member = member
            }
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
