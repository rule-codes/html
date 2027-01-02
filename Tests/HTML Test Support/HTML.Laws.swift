public import HTML

extension HTML {
    public enum Laws {}
}

extension HTML.Laws {
    public static func repeats(_ view: some HTML.View) throws(HTML.Render.Configuration.Error) -> Bool {
        try String(view) == String(view)
    }

    public static func ordered(_ document: some HTML.Document.`Protocol`) throws(HTML.Render.Configuration.Error) -> Bool {
        let html = try String(document)
        let parts = html.split(separator: "<body", maxSplits: 1, omittingEmptySubsequences: false)
        return html.hasPrefix("<!doctype html>") && parts.count == 2 && parts[0].contains("<head")
    }
}
