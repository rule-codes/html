#if CSS
    public import HTML
    public import HTML_CSS
    import W3C_CSS

    extension HTML.Laws {
        public static func carries(_ view: some HTML.View & HTML.Declared) throws(HTML.Render.Configuration.Error) -> Bool {
            let html = try String(HTML.Document { view })
            return view.declared.allSatisfy { html.contains($0.declaration.description) }
        }
    }
#endif
