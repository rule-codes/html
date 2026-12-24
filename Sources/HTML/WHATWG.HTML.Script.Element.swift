import WHATWG_HTML

extension WHATWG.HTML.Script.Element {
    public static func js(nonce: WHATWG.HTML.Nonce.Attribute? = nil) -> HTML.Script.Filled {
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
