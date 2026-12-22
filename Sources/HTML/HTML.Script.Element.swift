import WHATWG_HTML
import WHATWG_HTML_Render

extension HTML.Script.Element {
    public static func js(nonce: HTML.Nonce.Attribute? = nil) -> Filled {
        let element = Self(nonce: nonce)
        return element { marking }
    }

    public static let marking: WHATWG.HTML.Script.Text = {
        do {
            return try WHATWG.HTML.Script.Text(
                validating: #"document.documentElement.classList.add("js")"#
            )
        } catch {
            preconditionFailure("The text holds no less-than sign, so it meets the script restriction")
        }
    }()
}
