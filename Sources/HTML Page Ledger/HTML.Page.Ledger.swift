#if Ledger
    public import HTML
    public import HTML_Page
    import TOML
    import TOML_Standard_Library_Integration

    extension HTML.Page {
        public struct Ledger: Sendable, Hashable {
            public var folder: Path
            public var pages: [Path: Entry]
            public var duties: [Duty]
            public var released: Set<Path>
            public var skipped: Set<Path>
            public var claims: [String: String]
            public var requirements: String?

            public init(
                folder: Path = "/",
                pages: [Path: Entry],
                duties: [Duty] = [],
                released: Set<Path> = [],
                skipped: Set<Path> = [],
                claims: [String: String] = [:],
                requirements: String? = nil
            ) {
                self.folder = folder.folder
                self.pages = pages
                self.duties = duties
                self.released = released
                self.skipped = skipped
                self.claims = claims
                self.requirements = requirements
            }
        }
    }

    extension HTML.Page.Ledger {
        func words(_ wording: HTML.Page.Ledger.Wording) -> String? {
            switch wording {
            case .words(let words): words
            case .claim(let name): claims[name]
            case .requirements: requirements
            }
        }

        func backing(of path: HTML.Page.Ledger.Path) -> [String] {
            let said = duties.filter { $0.scope == .page(path) }.flatMap(\.says).compactMap(words)
            return (claims.values + said).map(\.tidied).filter { !$0.isEmpty }
        }
    }

    extension HTML.Page.Ledger {
        public init(
            toml: String,
            claims: String? = nil,
            requirements: String? = nil,
            folder: HTML.Page.Ledger.Path = "/"
        ) throws(DecodingError) {
            let written = try TOML.decode(Written.self, from: toml)
            var stated: [Written.Claim] = []
            if let claims { stated = try TOML.decode(Written.Claims.self, from: claims).claim }
            self.init(
                folder: folder,
                pages: Swift.Dictionary(
                    (written.page ?? [:]).sorted { $0.key < $1.key }.map { (HTML.Page.Ledger.Path($0.key), $0.value.entry) },
                    uniquingKeysWith: { first, _ in first }
                ),
                duties: (written.duty ?? []).map(\.duty),
                released: Set((written.released ?? []).map { HTML.Page.Ledger.Path($0) }),
                skipped: Set((written.skip ?? [:]).keys.map { HTML.Page.Ledger.Path("/\($0)/") }),
                claims: Swift.Dictionary(stated.map { ($0.id, $0.says) }, uniquingKeysWith: { _, last in last }),
                requirements: requirements
            )
        }
    }
#endif
