#if Markdown
    import CommonMark
    import WHATWG_URL

    extension Markdown.HTML.Trust {
        public func admits(address: String) -> Bool {
            guard self == .untrusted else { return true }
            let read = address.unicodeScalars
                .filter { $0 != "\t" && $0 != "\n" && $0 != "\r" }
                .drop { $0.value <= 0x20 }
            guard let colon = read.firstIndex(of: ":") else { return true }
            do throws(WHATWG.URL.Scheme.Error) {
                let scheme = try WHATWG.URL.Scheme(String(String.UnicodeScalarView(read[..<colon])))
                return Self.schemes.contains(scheme.value)
            } catch {
                return true
            }
        }

        private static let schemes: Swift.Set<String> = ["ftp", "http", "https", "mailto", "tel", "xmpp"]
    }

    extension Markdown.HTML.Trust {
        func admitted(_ item: CommonMark.HTML.Fragment.Item) -> CommonMark.HTML.Fragment.Item {
            guard self == .untrusted else { return item }
            switch item {
            case .raw(let html):
                return .text(html)

            case .element(.anchor(var anchor, let title), let children):
                if let href = anchor.href, !admits(address: href.description) { anchor.href = nil }
                return .element(.anchor(anchor, title: title), children)

            case .element(.image(var image, let title), let children):
                if let source = image.src, !admits(address: source.description) { image.src = nil }
                return .element(.image(image, title: title), children)

            case .element, .text, .block, .inline:
                return item
            }
        }
    }
#endif
