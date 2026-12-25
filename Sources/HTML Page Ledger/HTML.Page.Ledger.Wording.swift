#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public enum Wording: Sendable, Hashable {
            case words(String)
            case claim(String)
            case requirements
        }
    }

    extension HTML.Page.Ledger.Wording {
        public init(_ text: String) {
            self =
                if text == "{requirements}" {
                    .requirements
                } else if text.hasPrefix("{claim:"), text.hasSuffix("}") {
                    .claim(String(text.dropFirst("{claim:".count).dropLast()))
                } else {
                    .words(text)
                }
        }
    }

    extension HTML.Page.Ledger.Wording: ExpressibleByStringLiteral {
        public init(stringLiteral value: String) {
            self.init(value)
        }
    }

    extension HTML.Page.Ledger.Wording: CustomStringConvertible {
        public var description: String {
            switch self {
            case .words(let words): words
            case .claim(let name): "{claim:\(name)}"
            case .requirements: "{requirements}"
            }
        }
    }
#endif
