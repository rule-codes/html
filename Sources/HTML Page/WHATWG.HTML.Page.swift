public import WHATWG_HTML
import WHATWG_HTML_Shared
import WHATWG_HTML_Tokenizer

extension WHATWG.HTML.Page {
    /// The page as the WHATWG tokenizer reads `html`. Nothing is invented from a broken page: what cannot be read is
    /// left out.
    public init(_ html: String) {
        self.init()
        var plain: [UInt8] = []
        var open: (href: String, start: Int)?
        var inside: (tag: WHATWG.HTML.Token.Tag, depth: Int, body: String)?
        for token in WHATWG.HTML.Tokenizer(html) {
            if let element = inside {
                switch token {
                case .text(let body):
                    inside?.body += body

                case .start(let tag) where tag.name == element.tag.name:
                    inside?.depth += 1

                case .end(let tag) where tag.name == element.tag.name:
                    if element.depth > 0 {
                        inside?.depth -= 1
                    } else {
                        Self.take(element.tag, body: element.body, into: &self)
                        inside = nil
                    }

                default:
                    break
                }
                continue
            }
            switch token {
            case .text(let words):
                plain.append(contentsOf: words.utf8)

            case .start(let tag):
                switch tag.name {
                case "script", "style", "title", "noscript", "template":
                    inside = (tag, 0, "")

                case "meta":
                    let key = tag[attribute: "property"] ?? tag[attribute: "name"] ?? tag[attribute: "itemprop"]
                    if let key = key?.lowercased(), let content = tag[attribute: "content"], meta[key] == nil {
                        let value = Self.collapsed(content)
                        if !value.isEmpty { meta[key] = value }
                    }

                case "link":
                    if let rel = tag[attribute: "rel"]?.lowercased(), let href = tag[attribute: "href"] {
                        links.append(Link(rel: rel, href: href, size: Self.size(tag[attribute: "sizes"])))
                    }

                case "a":
                    open = tag[attribute: "href"].map { ($0, plain.count) }

                default:
                    plain.append(UInt8(ascii: " "))
                }

            case .end(let tag):
                if tag.name == "a" {
                    if let anchor = open {
                        let words = Self.collapsed(String(decoding: plain[anchor.start...], as: UTF8.self))
                        anchors.append(Anchor(href: anchor.href, text: words))
                    }
                    open = nil
                } else {
                    plain.append(UInt8(ascii: " "))
                }

            case .doctype, .comment, .instruction:
                break
            }
        }
        if let element = inside { Self.take(element.tag, body: element.body, into: &self) }
        text = Self.collapsed(String(decoding: plain, as: UTF8.self))
    }

    /// Keeps the body of an element whose content is not page text: a JSON-LD script, or the first title.
    private static func take(_ tag: WHATWG.HTML.Token.Tag, body: String, into page: inout Self) {
        if tag.name == "script", tag[attribute: "type"]?.lowercased().contains("ld+json") == true {
            page.data.append(body)
        } else if tag.name == "title", page.title == nil {
            let value = collapsed(body)
            page.title = value.isEmpty ? nil : value
        }
    }

    /// The largest width a `sizes` attribute names, such as 180 for `32x32 180x180`; 0 for none or `any`.
    static func size(_ sizes: String?) -> Int {
        guard let sizes else { return 0 }
        return sizes.lowercased().split(separator: " ").compactMap { Int($0.split(separator: "x").first ?? "") }.max() ?? 0
    }

    /// The text with each run of white space made one space, and none at either end.
    public static func collapsed(_ text: String) -> String {
        text.split(whereSeparator: \.isWhitespace).joined(separator: " ")
    }

    /// The text with its character references decoded as the tokenizer decodes text in RCDATA, as in a `textarea`:
    /// for a value that is not markup, such as a string in a JSON-LD script.
    public static func decoded(_ text: String) -> String {
        guard text.contains("&") else { return text }
        var decoded = ""
        for token in WHATWG.HTML.Tokenizer("<textarea>" + text) {
            if case .text(let words) = token { decoded += words }
        }
        return decoded
    }
}
