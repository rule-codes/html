#if Markdown
    import HTML

    extension HTML.Builder {
        @_disfavoredOverload
        static func buildExpression(_ expression: some HTML.View) -> HTML.Erased {
            HTML.Erased(expression)
        }

        @_disfavoredOverload
        static func buildFinalResult(_ component: some HTML.View) -> HTML.Erased {
            HTML.Erased(component)
        }
    }
#endif
