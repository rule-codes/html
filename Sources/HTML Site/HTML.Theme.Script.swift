#if Site
    public import CSS_HTML_Render
    public import HTML
    import Domain

    extension HTML.Theme {
        public enum Script {}
    }

    extension HTML.Theme.Script {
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

        static func literal(_ key: String) -> String {
            var text: [UInt8] = [0x22]
            var rest = Substring(key).utf8
            while let byte = rest.popFirst() {
                switch byte {
                case 0x22: text += [0x5C, 0x22]
                case 0x5C: text += [0x5C, 0x5C]
                case 0x3C, 0x00...0x1F: text += Array(unicodeEscape(UInt16(byte)).utf8)

                case 0xE2 where rest.starts(with: [0x80, 0xA8]):
                    rest.removeFirst(2)
                    text += Array(unicodeEscape(0x2028).utf8)

                case 0xE2 where rest.starts(with: [0x80, 0xA9]):
                    rest.removeFirst(2)
                    text += Array(unicodeEscape(0x2029).utf8)

                default: text.append(byte)
                }
            }
            text.append(0x22)
            return String(decoding: text, as: UTF8.self)
        }

        static func unicodeEscape(_ value: UInt16) -> String {
            let hex = String(value, radix: 16)
            return "\\u" + String(repeating: "0", count: 4 - hex.count) + hex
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
