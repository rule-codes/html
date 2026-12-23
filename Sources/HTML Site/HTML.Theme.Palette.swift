#if Site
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
            let colors: [(HTML.Theme.Variable.Color, CSS.Color)] = [
                (HTML.Theme.Variable.page, palette.page),
                (HTML.Theme.Variable.surface, palette.surface),
                (HTML.Theme.Variable.deep, palette.deep),
                (HTML.Theme.Variable.raised, palette.raised),
                (HTML.Theme.Variable.ink, palette.ink),
                (HTML.Theme.Variable.soft, palette.soft),
                (HTML.Theme.Variable.faint, palette.faint),
                (HTML.Theme.Variable.line, palette.line),
                (HTML.Theme.Variable.onInk, palette.onInk),
                (HTML.Theme.Variable.accent, palette.accent),
                (HTML.Theme.Variable.focus, palette.focus),
                (HTML.Theme.Variable.ok, palette.ok),
                (HTML.Theme.Variable.warn, palette.warn),
                (HTML.Theme.Variable.danger, palette.danger),
                (HTML.Theme.Variable.Syntax.keyword, palette.syntax.keyword),
                (HTML.Theme.Variable.Syntax.string, palette.syntax.string),
                (HTML.Theme.Variable.Syntax.number, palette.syntax.number),
                (HTML.Theme.Variable.Syntax.comment, palette.syntax.comment),
                (HTML.Theme.Variable.Syntax.declaration, palette.syntax.declaration),
                (HTML.Theme.Variable.Syntax.type, palette.syntax.type),
                (HTML.Theme.Variable.Syntax.member, palette.syntax.member),
            ]
            return colors.map { variable, color in
                variable(theme == .light ? color.light : color.dark)
            }
        }
    }
#endif
