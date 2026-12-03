public import WHATWG_HTML

extension WHATWG.HTML.Page {
    /// A `link` element: its relation in lowercase, its address as written, and the largest size its `sizes` names.
    public struct Link: Sendable, Hashable {
        public let rel: String
        public let href: String
        /// The largest width in `sizes`, such as 180 for `180x180`; 0 when it names none.
        public let size: Int

        public init(rel: String, href: String, size: Int = 0) {
            self.rel = rel
            self.href = href
            self.size = size
        }
    }
}
