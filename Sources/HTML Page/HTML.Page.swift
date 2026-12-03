public import WHATWG_HTML

extension WHATWG.HTML {
    /// What an HTML page says about itself: its title, its meta values, its links, its anchors, its JSON-LD scripts
    /// and its text. The page is read with the WHATWG tokenizer, so every value arrives with its character references
    /// decoded once, and what a comment, a script, a style, a `noscript` or a `template` holds is not page text.
    public struct Page: Sendable, Hashable {
        /// The first `title`, its white space collapsed; nil when it is empty.
        public var title: String?
        /// Each meta element's `content`, keyed by its `property`, `name` or `itemprop` in lowercase; the first wins.
        public var meta: [String: String]
        /// Every `link` with a `rel` and an `href`, in order.
        public var links: [Link]
        /// Every `a` with an `href`, in order, with the text it holds.
        public var anchors: [Anchor]
        /// The text of every script whose type is JSON-LD, in order.
        public var data: [String]
        /// The page's text, its white space collapsed.
        public var text: String

        public init(
            title: String? = nil,
            meta: [String: String] = [:],
            links: [Link] = [],
            anchors: [Anchor] = [],
            data: [String] = [],
            text: String = ""
        ) {
            self.title = title
            self.meta = meta
            self.links = links
            self.anchors = anchors
            self.data = data
            self.text = text
        }
    }
}
