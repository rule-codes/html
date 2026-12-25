#if Ledger
    public import HTML
    public import HTML_Page
    import W3C
    import W3C_XML

    extension HTML.Page.Ledger {
        public enum Feed {}
    }

    extension HTML.Page.Ledger.Feed {
        static func fault(_ feed: HTML.Page.Ledger.Path, in site: HTML.Page.Ledger.Site) -> Fault? {
            guard let text = site.text(feed) else { return nil }
            let document: W3C.XML.Document
            do throws(W3C.XML.Parse.Error) {
                document = try W3C.XML.Document(text)
            } catch {
                return .unreadable(feed, error.description)
            }
            guard
                let address = document.root.descendants("enclosure").first?.attribute("url"),
                let newest = archive(at: address)
            else { return nil }
            let current = feed.sibling(newest)
            let latest = feed.sibling(String(newest.prefix { $0 != "-" }) + "-latest.zip")
            guard let bytes = site.files[current] else { return .unbuilt(feed, newest: current) }
            guard let offered = site.files[latest] else { return .missing(latest) }
            return offered == bytes ? nil : .stale(latest, newest: current)
        }

        private static func archive(at address: String) -> String? {
            let name = address.prefix { $0 != "?" && $0 != "#" }.split(separator: "/").last ?? ""
            let parts = name.split(separator: "-", omittingEmptySubsequences: false)
            guard
                parts.count == 2, let title = parts.first, let rest = parts.last,
                !title.isEmpty, title.allSatisfy({ $0.isLetter && $0.isASCII }), rest.hasSuffix(".zip")
            else { return nil }
            let version = rest.dropLast(".zip".count)
            guard !version.isEmpty, version.allSatisfy({ ("0"..."9").contains($0) || $0 == "." }) else { return nil }
            return String(name)
        }
    }
#endif
