#if Markdown
    import WHATWG_HTML_Render

    extension WHATWG.HTML.Builder {
        @_disfavoredOverload
        static func buildExpression(_ expression: some WHATWG.HTML.View) -> WHATWG.HTML.Erased {
            WHATWG.HTML.Erased(expression)
        }

        @_disfavoredOverload
        static func buildFinalResult(_ component: some WHATWG.HTML.View) -> WHATWG.HTML.Erased {
            WHATWG.HTML.Erased(component)
        }
    }
#endif
