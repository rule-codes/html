#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public struct Path: Sendable, Hashable {
            public let text: String

            public init(_ text: String) {
                let rooted = text.hasPrefix("/") ? text : "/" + text
                self.text = rooted.hasSuffix("/index.html") ? String(rooted.dropLast("index.html".count)) : rooted
            }
        }
    }

    extension HTML.Page.Ledger.Path {
        var folder: Self {
            text.hasSuffix("/") ? self : Self(text + "/")
        }

        var name: Substring {
            text[(text.lastIndex(of: "/").map(text.index(after:)) ?? text.startIndex)...]
        }

        var ancestry: Set<Self> {
            Set(text.indices.filter { text[$0] == "/" }.map { Self(String(text[...$0])) } + [self])
        }

        func sibling(_ name: some StringProtocol) -> Self {
            Self(String(text.dropLast(self.name.count)) + String(name))
        }
    }

    extension HTML.Page.Ledger.Path: Comparable {
        public static func < (lhs: Self, rhs: Self) -> Bool {
            lhs.text < rhs.text
        }
    }

    extension HTML.Page.Ledger.Path: ExpressibleByStringLiteral {
        public init(stringLiteral value: String) {
            self.init(value)
        }
    }

    extension HTML.Page.Ledger.Path: CustomStringConvertible {
        public var description: String { text }
    }
#endif
