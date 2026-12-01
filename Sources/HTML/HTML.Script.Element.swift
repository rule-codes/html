import HTML_Rendering
import HTML_Standard

extension HTML.Script.Element {
    /// An inline script that adds the class `js` to the root element, so a style can tell
    /// whether scripts run. Its text is `document.documentElement.classList.add("js")`.
    ///
    /// Put it in the head, before the style sheets, so a style that selects `.js` applies
    /// before the first paint. Pass the page's `nonce` when its content security policy
    /// needs one.
    public static func js(nonce: HTML.Nonce.Attribute? = nil) -> Filled {
        let element = Self(nonce: nonce)
        return element { text }
    }

    private static let text: WHATWG.HTML.Script.Text = {
        do {
            return try WHATWG.HTML.Script.Text(
                validating: #"document.documentElement.classList.add("js")"#
            )
        } catch {
            preconditionFailure("The text holds no less-than sign, so it meets the script restriction")
        }
    }()
}
