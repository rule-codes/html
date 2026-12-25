#if Ledger
    extension String {
        var straightened: String {
            String(
                map { character in
                    switch character {
                    case "\u{2018}", "\u{2019}": "'"
                    case "\u{201C}", "\u{201D}": "\""
                    default: character
                    }
                }
            )
        }

        var tidied: String {
            split(whereSeparator: \.isWhitespace).reduce(into: "") { text, word in
                if !text.isEmpty, let first = word.first, !":;,.)".contains(first) { text += " " }
                text += word
            }
        }
    }
#endif
