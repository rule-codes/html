#if WhatwgUrl || Fetch || Ledger
    import HTML
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension HTML.Page {
        struct Main {
            private(set) var blocks: [String] = []
            private var text: [UInt8] = []
            private var isOpen = false
            private var isPreformatted = false
        }
    }

    extension HTML.Page.Main {
        mutating func read(_ token: WHATWG.HTML.Token) {
            switch token {
            case .start(let tag):
                separate(tag)
                if tag.name == "main" { isOpen = true }
                if tag.name == "pre" { isPreformatted = true }

            case .end(let tag):
                separate(tag)
                if tag.name == "main" { isOpen = false }
                if tag.name == "pre" { isPreformatted = false }

            case .text(let words):
                if isOpen { write(words) }

            case .doctype, .comment, .instruction:
                break
            }
        }

        mutating func close() {
            let block = HTML.Page.collapsed(String(decoding: text, as: UTF8.self))
            if !block.isEmpty { blocks.append(block) }
            text = []
        }

        private mutating func separate(_ tag: WHATWG.HTML.Token.Tag) {
            switch tag.display {
            case .block: close()
            case .lineBreak: text.append(UInt8(ascii: " "))
            case .inline, .none: break
            }
        }

        private mutating func write(_ words: String) {
            for byte in words.utf8 {
                if isPreformatted && byte == UInt8(ascii: "\n") {
                    close()
                } else {
                    text.append(byte)
                }
            }
        }
    }
#endif
