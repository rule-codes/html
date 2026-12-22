#if Markdown
    import CSS
    import CSS_HTML_Render
    import CSS_Layout
    import CSS_Theming
    import WHATWG_HTML_Render
    import Layout

    extension Markdown.HTML.Render.Configuration.Directives.Directive {

        public enum Result: Sendable {

            case rendered(WHATWG.HTML.Erased)

            case useDefault

            case suppress
        }
    }
#endif
