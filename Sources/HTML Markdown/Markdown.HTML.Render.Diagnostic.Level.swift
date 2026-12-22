#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Diagnostic {

        public struct Level: Sendable {
            var icon: Markdown.HTML.Render.Diagnostic.Icon
            var iconColor: CSS.Color
            var highlightColor: CSS.Color
            var underlineColor: CSS.Color?
            var backgroundColor: CSS.Color
            var detailBackgroundColor: CSS.Color
            var buttonBackgroundColor: CSS.Color
        }
    }

    extension Markdown.HTML.Render.Diagnostic.Level {
        public static let error = Self(
            icon: .error,
            iconColor: .text.error,
            highlightColor: .background.muted.error,
            underlineColor: .border.error,
            backgroundColor: .background.error,
            detailBackgroundColor: .background.muted.error,
            buttonBackgroundColor: .background.tertiary
        )

        public static let issue = Self(
            icon: .failure,
            iconColor: .text.error,
            highlightColor: .background.muted.error,
            backgroundColor: .background.error,
            detailBackgroundColor: .background.muted.error,
            buttonBackgroundColor: .background.tertiary
        )

        public static let knownIssue = Self(
            icon: .failure,
            iconColor: .gray,
            highlightColor: .background.tertiary,
            backgroundColor: .background.neutral,
            detailBackgroundColor: .background.tertiary,
            buttonBackgroundColor: .background.secondary
        )

        public static let runtimeWarning = Self(
            icon: .warning,
            iconColor: .purple,
            highlightColor: .background.muted.info,
            backgroundColor: .background.info,
            detailBackgroundColor: .background.muted.info,
            buttonBackgroundColor: .background.tertiary
        )

        public static let warning = Self(
            icon: .warning,
            iconColor: .yellow,
            highlightColor: .background.muted.warning,
            underlineColor: .border.warning,
            backgroundColor: .background.warning,
            detailBackgroundColor: .background.muted.warning,
            buttonBackgroundColor: .background.tertiary
        )
    }

    extension Markdown.HTML.Render.Diagnostic.Level: Swift.Equatable {}
    extension Markdown.HTML.Render.Diagnostic.Level: Swift.Hashable {}
#endif
