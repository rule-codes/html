#if CSS
    public import CSS
    import HTML
    public import Theme

    extension HTML.Theme {
        public struct Palette: Sendable, Hashable {
            public var page: CSS.Color
            public var surface: CSS.Color
            public var deep: CSS.Color
            public var raised: CSS.Color
            public var ink: CSS.Color
            public var soft: CSS.Color
            public var faint: CSS.Color
            public var line: CSS.Color
            public var onInk: CSS.Color
            public var accent: CSS.Color
            public var focus: CSS.Color
            public var ok: CSS.Color
            public var warn: CSS.Color
            public var danger: CSS.Color
            public var syntax: Syntax

            public init(
                page: CSS.Color,
                surface: CSS.Color,
                deep: CSS.Color,
                raised: CSS.Color,
                ink: CSS.Color,
                soft: CSS.Color,
                faint: CSS.Color,
                line: CSS.Color,
                onInk: CSS.Color,
                accent: CSS.Color,
                focus: CSS.Color,
                ok: CSS.Color,
                warn: CSS.Color,
                danger: CSS.Color,
                syntax: Syntax = .xcode
            ) {
                self.page = page
                self.surface = surface
                self.deep = deep
                self.raised = raised
                self.ink = ink
                self.soft = soft
                self.faint = faint
                self.line = line
                self.onInk = onInk
                self.accent = accent
                self.focus = focus
                self.ok = ok
                self.warn = warn
                self.danger = danger
                self.syntax = syntax
            }
        }
    }

    extension HTML.Theme.Palette {
        public static func declarations(
            _ palette: Self,
            in theme: Theme::Theme
        ) -> [W3C.CSS.Declaration] {
            typealias Variable = HTML.Theme.Variable
            let colors: [(Variable.Color, CSS.Color)] = [
                (Variable.page, palette.page),
                (Variable.surface, palette.surface),
                (Variable.deep, palette.deep),
                (Variable.raised, palette.raised),
                (Variable.ink, palette.ink),
                (Variable.soft, palette.soft),
                (Variable.faint, palette.faint),
                (Variable.line, palette.line),
                (Variable.onInk, palette.onInk),
                (Variable.accent, palette.accent),
                (Variable.focus, palette.focus),
                (Variable.ok, palette.ok),
                (Variable.warn, palette.warn),
                (Variable.danger, palette.danger),
                (Variable.Syntax.keyword, palette.syntax.keyword),
                (Variable.Syntax.string, palette.syntax.string),
                (Variable.Syntax.number, palette.syntax.number),
                (Variable.Syntax.comment, palette.syntax.comment),
                (Variable.Syntax.declaration, palette.syntax.declaration),
                (Variable.Syntax.type, palette.syntax.type),
                (Variable.Syntax.member, palette.syntax.member),
            ]
            return colors.map { variable, color in
                variable(theme == .light ? color.light : color.dark)
            }
        }
    }
#endif
