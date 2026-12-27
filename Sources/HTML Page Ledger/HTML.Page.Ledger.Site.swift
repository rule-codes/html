#if Ledger
    public import HTML
    public import HTML_Page
    public import IETF_RFC_5646
    internal import Product_Macro

    extension HTML.Page.Ledger {
        @Memberwise
        public struct Site: Sendable {
            public var pages: [Path: HTML.Page]
            public var files: [Path: [UInt8]]
            public var served: Set<Path> = []
            public var style: Path = "/style.css"
            public var pairs: [Style.Pair]
            public var language: IETF.RFC.`5646`.Tag = .en
        }
    }

    extension HTML.Page.Ledger.Site {
        func text(_ path: HTML.Page.Ledger.Path) -> String? {
            files[path].map { String(decoding: $0, as: UTF8.self) }
        }
    }

    extension HTML.Page.Ledger.Site: Hashable {}
#endif
