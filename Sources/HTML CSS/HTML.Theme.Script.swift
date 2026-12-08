#if CSS
    public import CSS
    public import HTML
    import Domain

    extension HTML.Theme {
        /// The scripts that keep the scheme a reader chose. A theme without a key has none.
        public enum Script {}
    }

    extension HTML.Theme.Script {
        /// Before the page is drawn: the stored choice, `light` or `dark`, as the root's `data-theme`.
        public static func stored(_ theme: HTML.Theme) -> WHATWG.HTML.Script.Text? {
            guard let key = theme.key.map(literal) else { return nil }
            guard theme.domain != nil else {
                return text(#"try{var t=localStorage.getItem(\#(key));if(t==="light"||t==="dark")document.documentElement.dataset.theme=t}catch(e){}"#)
            }
            return text(
                #"try{var k=\#(key),t=localStorage.getItem(k);"#
                    + #"if(t!=="light"&&t!=="dark")document.cookie.split("; ").forEach(function(c){if(c.indexOf(k+"=")===0)t=c.slice(k.length+1)});"#
                    + #"if(t==="light"||t==="dark")document.documentElement.dataset.theme=t}catch(e){}"#
            )
        }

        /// After the page is drawn: a click on a `data-theme-set` button stores its choice and shows it,
        /// and each such button says by `aria-pressed` whether its choice is the one in force.
        public static func switching(_ theme: HTML.Theme) -> WHATWG.HTML.Script.Text? {
            guard let key = theme.key.map(literal) else { return nil }
            let keep = theme.domain.map(\.name).map(literal).map { domain in
                #"document.cookie=k+"="+(t||"system")+";domain="+\#(domain)+";path=/;max-age=31536000;samesite=lax;secure";"#
            }
            return text(
                #"(function(){var r=document.documentElement,k=\#(key);"#
                    + #"function keep(t){\#(keep ?? "")}"#
                    + #"function show(t){if(t==="light"||t==="dark")r.dataset.theme=t;else delete r.dataset.theme;"#
                    + #"document.querySelectorAll("[data-theme-set]").forEach(function(b){b.setAttribute("aria-pressed",String((b.dataset.themeSet||"system")===(t||"system")))})}"#
                    + #"var t=null;try{t=localStorage.getItem(k)}catch(e){}show(t);if(t)keep(t);"#
                    + #"document.addEventListener("click",function(e){var b=e.target.closest&&e.target.closest("[data-theme-set]");if(!b)return;"#
                    + #"var t=b.dataset.themeSet;try{localStorage.setItem(k,t)}catch(e){}keep(t);show(t)})})()"#
            )
        }

        /// The key as a JavaScript string literal: quotes, backslashes, controls and `<` escaped.
        static func literal(_ key: String) -> String {
            var text = "\""
            // swift-linter:disable:next string utf8 scanning
            // REASON: ECMA-262 §12.9.4 (String Literals) escapes by code point: U+2028 and U+2029 are one scalar each, not bytes.
            for scalar in key.unicodeScalars {
                switch scalar {
                case "\"": text += "\\\""
                case "\\": text += "\\\\"

                case "<", "\u{2028}", "\u{2029}", "\u{00}"..."\u{1F}":
                    let hex = String(scalar.value, radix: 16)
                    text += "\\u" + String(repeating: "0", count: 4 - hex.count) + hex

                default: text.unicodeScalars.append(scalar)
                }
            }
            return text + "\""
        }

        static func text(_ source: String) -> WHATWG.HTML.Script.Text {
            do {
                return try WHATWG.HTML.Script.Text(validating: source)
            } catch {
                preconditionFailure("The key's < is escaped, so the text meets the script restriction")
            }
        }
    }
#endif
