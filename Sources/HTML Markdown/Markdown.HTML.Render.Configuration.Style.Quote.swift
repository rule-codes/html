#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Configuration.Style {

        public struct Quote: Sendable {
            public var style:
                @Sendable (_ name: String) -> (
                    backgroundColor: CSS.Color, borderColor: CSS.Color
                )

            public init(
                _ style:
                    @escaping @Sendable (_ name: String) -> (
                        backgroundColor: CSS.Color, borderColor: CSS.Color
                    )
            ) {
                self.style = style
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Style.Quote {
        public static var `default`: Self {
            .init { name in
                switch name {
                case "Warning", "Correction":
                    return (backgroundColor: .background.warning, borderColor: .border.warning)

                case "Important":
                    return (
                        backgroundColor: .background.highlighted, borderColor: .border.highlighted
                    )

                case "Announcement", "Tip":
                    return (backgroundColor: .background.info, borderColor: .border.info)

                default:
                    return (backgroundColor: .background.neutral, borderColor: .border.neutral)
                }
            }
        }

        public func adding(
            _ name: String,
            backgroundColor: CSS.Color,
            borderColor: CSS.Color
        ) -> Self {
            Markdown.HTML.Render.Configuration.Style.Quote { n in
                if n == name { return (backgroundColor: backgroundColor, borderColor: borderColor) }
                return self.style(n)
            }
        }
    }
#endif
