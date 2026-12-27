#if Ledger
    import HTML
    import HTML_Page
    import WHATWG_URL

    extension HTML.Page.Ledger {
        struct Books {
            private let site: Site
            private let ledgers: [HTML.Page.Ledger]
            private let built: [Path: HTML.Page]
            private let released: Set<Path>
            private let texts: [Path: String]

            init(_ site: Site, _ ledgers: [HTML.Page.Ledger]) {
                let released = ledgers.reduce(into: Set<Path>()) { $0.formUnion($1.released) }
                let skipped = ledgers.reduce(into: Set<Path>()) { $0.formUnion($1.skipped) }
                self.site = site
                self.ledgers = ledgers
                self.released = released
                let built = site.pages.filter { path, _ in
                    path != "/404.html" && !released.contains(path) && skipped.isDisjoint(with: path.ancestry)
                }
                self.built = built
                self.texts = built.mapValues { $0.text.straightened.tidied }
            }
        }
    }

    extension HTML.Page.Ledger.Books {
        private var pages: [(key: HTML.Page.Ledger.Path, value: HTML.Page)] {
            built.sorted { $0.key < $1.key }
        }

        private var entries: [(path: HTML.Page.Ledger.Path, entry: HTML.Page.Ledger.Entry, ledger: HTML.Page.Ledger)] {
            ledgers.flatMap { ledger in
                ledger.pages.sorted { $0.key < $1.key }.map { ($0.key, $0.value, ledger) }
            }
        }

        var measures: [HTML.Page.Ledger.Measure] {
            entries.compactMap { path, entry, _ in
                built[path].map {
                    let prose = HTML.Page.Ledger.Prose($0)
                    return HTML.Page.Ledger.Measure(path: path, words: prose.words, ease: prose.ease, entry: entry)
                }
            }
        }

        var problems: [HTML.Page.Ledger.Problem] {
            unlisted + entries.flatMap { sizes($0.path, $0.entry) } + ledgers.flatMap(duties)
                + entries.flatMap { facts($0.path, $0.entry, $0.ledger) } + pages.flatMap { form($0.key, $0.value) }
        }

        private var unlisted: [HTML.Page.Ledger.Problem] {
            let listed = Set(ledgers.flatMap(\.pages.keys))
            return pages.filter { !listed.contains($0.key) }.map { .page($0.key, .unlisted) }
        }

        private func sizes(_ path: HTML.Page.Ledger.Path, _ entry: HTML.Page.Ledger.Entry) -> [HTML.Page.Ledger.Problem] {
            guard let page = built[path] else { return [.page(path, .unbuilt)] }
            let prose = HTML.Page.Ledger.Prose(page)
            var problems: [HTML.Page.Ledger.Problem] = []
            if prose.words > entry.words { problems.append(.page(path, .words(prose.words, budget: entry.words))) }
            if prose.ease < entry.ease { problems.append(.page(path, .ease(prose.ease, floor: entry.ease))) }
            return problems
        }

        private func duties(_ ledger: HTML.Page.Ledger) -> [HTML.Page.Ledger.Problem] {
            ledger.duties.flatMap { duty in
                paths(of: duty, in: ledger).flatMap { path in
                    duty.says.compactMap { wording -> HTML.Page.Ledger.Problem? in
                        guard let words = ledger.words(wording) else {
                            return .page(path, .unknown(wording, duty: duty.id))
                        }
                        guard let text = texts[path], !text.contains(words.tidied) else { return nil }
                        return .page(path, .unsaid(words, duty: duty.id, law: duty.law))
                    }
                }
            }
        }

        private func paths(of duty: HTML.Page.Ledger.Duty, in ledger: HTML.Page.Ledger) -> [HTML.Page.Ledger.Path] {
            switch duty.scope {
            case .every: built.keys.filter { $0.ancestry.contains(ledger.folder) }.sorted()
            case .page(let path): [path]
            }
        }

        private func facts(_ path: HTML.Page.Ledger.Path, _ entry: HTML.Page.Ledger.Entry, _ ledger: HTML.Page.Ledger) -> [HTML.Page.Ledger.Problem] {
            guard case .asked(let plain) = entry.evidence, let page = built[path] else { return [] }
            let backing = ledger.backing(of: path)
            return page.blocks.map(\.tidied).filter { !isBacked($0, by: backing, or: plain) }.map { .page(path, .unbacked($0)) }
        }

        private func isBacked(_ block: String, by backing: [String], or plain: [String]) -> Bool {
            plain.contains(where: block.hasPrefix) || backing.contains { block.contains($0) }
        }

        private func form(_ path: HTML.Page.Ledger.Path, _ page: HTML.Page) -> [HTML.Page.Ledger.Problem] {
            let titles = page.headings.count { $0 == 1 }
            var faults: [HTML.Page.Ledger.Fault] = []
            if !page.scripts.isEmpty || !page.loaded.isEmpty { faults.append(.script) }
            if page.language != site.language { faults.append(.language(page.language)) }
            if titles != 1 { faults.append(.titles(titles)) }
            faults += zip(page.headings, page.headings.dropFirst()).filter { $1 > $0 && $1 != $0 &+ 1 }.map { .heading($1, after: $0) }
            faults += page.anchors.map(\.href.value).filter { !$0.isEmpty && !leads($0) }.map { .link($0) }
            faults += page.markup.map { .markup(String($0.prefix(60)).tidied) }
            return faults.map { .page(path, $0) }
        }

        private func leads(_ reference: String) -> Bool {
            guard reference.hasPrefix("/") else { return true }
            let target = HTML.Page.Ledger.Path(String(reference.prefix { $0 != "#" }))
            return !site.served.isDisjoint(with: target.ancestry) || built[target.folder] != nil
                || released.contains(target.folder) || site.files[target] != nil
        }
    }
#endif
