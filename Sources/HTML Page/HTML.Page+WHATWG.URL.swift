public import WHATWG_HTML
public import WHATWG_URL

extension WHATWG.HTML.Page {
    /// The address `href` names on a page at `base`, as a browser resolves it; nil when it is empty, only a fragment,
    /// or not an http or https address.
    public static func resolved(_ href: String, at base: WHATWG.URL) -> WHATWG.URL? {
        guard !href.isEmpty, !href.hasPrefix("#"), let url = WHATWG.URL(parsing: href, base: base) else { return nil }
        let text = url.description
        return text.hasPrefix("https://") || text.hasPrefix("http://") ? url : nil
    }

    /// The page's icon: the largest `apple-touch-icon`, else the largest `icon`, resolved against `base`.
    public static func icon(_ page: Self, at base: WHATWG.URL) -> WHATWG.URL? {
        let touch = page.links.filter { $0.rel.contains("apple-touch-icon") }
        let icons = page.links.filter { $0.rel.split(separator: " ").contains("icon") }
        let pick = touch.max { $0.size < $1.size } ?? icons.max { $0.size < $1.size }
        return pick.flatMap { resolved($0.href, at: base) }
    }

    /// The first anchor whose address or text holds one of `words`, ignoring case, resolved against `base`.
    public static func link(_ page: Self, saying words: [String], at base: WHATWG.URL) -> WHATWG.URL? {
        let lowered = words.map { $0.lowercased() }
        return page.anchors
            .first { anchor in
                let said = (anchor.href + " " + anchor.text).lowercased()
                return lowered.contains { said.contains($0) }
            }
            .flatMap { resolved($0.href, at: base) }
    }

    public func icon(at base: WHATWG.URL) -> WHATWG.URL? { Self.icon(self, at: base) }

    public func link(saying words: [String], at base: WHATWG.URL) -> WHATWG.URL? { Self.link(self, saying: words, at: base) }
}
