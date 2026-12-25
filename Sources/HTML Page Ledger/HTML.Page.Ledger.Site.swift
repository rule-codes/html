#if Ledger
    public import HTML
    public import HTML_Page
    public import IETF_RFC_5646

    extension HTML.Page.Ledger {
        public struct Site: Sendable {
            public var pages: [Path: HTML.Page]
            public var files: [Path: [UInt8]]
            public var served: Set<Path>
            public var style: Path
            public var pairs: [Style.Pair]
            public var language: IETF.RFC.`5646`.Tag

            public init(
                pages: [Path: HTML.Page],
                files: [Path: [UInt8]],
                served: Set<Path> = [],
                style: Path = "/style.css",
                pairs: [Style.Pair],
                language: IETF.RFC.`5646`.Tag = .en
            ) {
                self.pages = pages
                self.files = files
                self.served = served
                self.style = style
                self.pairs = pairs
                self.language = language
            }
        }
    }

    extension HTML.Page.Ledger.Site {
        func text(_ path: HTML.Page.Ledger.Path) -> String? {
            files[path].map { String(decoding: $0, as: UTF8.self) }
        }
    }

    extension HTML.Page.Ledger.Site: Hashable {}
#endif
