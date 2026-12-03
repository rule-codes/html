public import HTML_Standard

extension HTML.Page {
    /// An `a` element: its address as written, and its text with the white space collapsed.
    public struct Anchor: Sendable, Hashable {
        public let href: String
        public let text: String

        public init(href: String, text: String) {
            self.href = href
            self.text = text
        }
    }
}
