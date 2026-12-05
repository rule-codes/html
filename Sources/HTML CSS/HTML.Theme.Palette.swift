#if CSS
    public import CSS
    import HTML
    public import Theme

    extension HTML.Theme {
        /// The colors every page of a site is drawn with, each with its light and its dark value.
        ///
        /// The stylesheet of a theme declares each as the custom property `HTML.Theme.Variable`
        /// names, so a style reads `.variable(HTML.Theme.Variable.ink)` and never a color.
        public struct Palette: Sendable, Hashable {
            /// The page behind everything.
            public var page: DarkModeColor
            /// A surface on the page: a card, a field, a sidebar.
            public var surface: DarkModeColor
            /// A surface set deeper than `surface`: a pressed or selected one.
            public var deep: DarkModeColor
            /// A surface raised above the page: a menu, a dialog.
            public var raised: DarkModeColor
            /// Text and lines drawn at full strength, and a filled button.
            public var ink: DarkModeColor
            /// Text that says less: a hint, a caption.
            public var soft: DarkModeColor
            /// Text that says least: a placeholder, a disabled control.
            public var faint: DarkModeColor
            /// A rule or a border.
            public var line: DarkModeColor
            /// Text and glyphs on `ink`.
            public var onInk: DarkModeColor
            /// The one color the site is known by.
            public var accent: DarkModeColor
            /// The ring around what has the keyboard's focus.
            public var focus: DarkModeColor
            public var ok: DarkModeColor
            public var warn: DarkModeColor
            public var danger: DarkModeColor

            public init(
                page: DarkModeColor,
                surface: DarkModeColor,
                deep: DarkModeColor,
                raised: DarkModeColor,
                ink: DarkModeColor,
                soft: DarkModeColor,
                faint: DarkModeColor,
                line: DarkModeColor,
                onInk: DarkModeColor,
                accent: DarkModeColor,
                focus: DarkModeColor,
                ok: DarkModeColor,
                warn: DarkModeColor,
                danger: DarkModeColor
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
            }
        }
    }

    extension HTML.Theme.Palette {
        /// One declaration per color, in the order the palette lists them.
        public static func declarations(
            _ palette: Self,
            in theme: Theme::Theme
        ) -> [W3C.CSS.Declaration] {
            typealias Variable = HTML.Theme.Variable
            let colors: [(Variable.Color, DarkModeColor)] = [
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
            ]
            return colors.map { variable, color in
                variable(theme == .light ? color.light : color.dark)
            }
        }
    }
#endif
