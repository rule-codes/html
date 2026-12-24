#if Markdown
    import CSS
    import CSS_Theming
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout

    extension Markdown.HTML.Render.Configuration.Directives.Directive {

        public enum Result: Sendable {

            case rendered(HTML.Erased)

            case useDefault

            case suppress
        }
    }
#endif
