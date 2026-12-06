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
            public var page: CSS.Color
            /// A surface on the page: a card, a field, a sidebar.
            public var surface: CSS.Color
            /// A surface set deeper than `surface`: a pressed or selected one.
            public var deep: CSS.Color
            /// A surface raised above the page: a menu, a dialog.
            public var raised: CSS.Color
            /// Text and lines drawn at full strength, and a filled button.
            public var ink: CSS.Color
            /// Text that says less: a hint, a caption.
            public var soft: CSS.Color
            /// Text that says least: a placeholder, a disabled control.
            public var faint: CSS.Color
            /// A rule or a border.
            public var line: CSS.Color
            /// Text and glyphs on `ink`.
            public var onInk: CSS.Color
            /// The one color the site is known by.
            public var accent: CSS.Color
            /// The ring around what has the keyboard's focus.
            public var focus: CSS.Color
            public var ok: CSS.Color
            public var warn: CSS.Color
            public var danger: CSS.Color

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
                danger: CSS.Color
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
            ]
            return colors.map { variable, color in
                variable(theme == .light ? color.light : color.dark)
            }
        }
    }
#endif
