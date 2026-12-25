#if WhatwgUrl || Fetch || Ledger
    import HTML
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension HTML.Page {
        struct Preformatted {
            private(set) var markup: [String] = []
            private var isOpen = false
            private var opening: Int?
        }
    }

    extension HTML.Page.Preformatted {
        mutating func read(_ token: WHATWG.HTML.Token, at range: Range<Int>, of html: String) {
            switch token {
            case .text:
                break

            case .start(let tag) where !isOpen:
                isOpen = tag.name == "pre"

            case .end(let tag) where tag.name == "pre":
                close(at: range.lowerBound, of: html)

            default:
                if isOpen, opening == nil { opening = range.lowerBound }
            }
        }

        mutating func close(at end: Int, of html: String) {
            if let opening {
                let source = html.utf8
                let start = source.index(source.startIndex, offsetBy: opening)
                let stop = source.index(source.startIndex, offsetBy: end)
                let line = source[start..<stop].prefix { $0 != UInt8(ascii: "\n") && $0 != UInt8(ascii: "\r") }
                markup.append(String(decoding: line, as: UTF8.self))
            }
            isOpen = false
            opening = nil
        }
    }
#endif
