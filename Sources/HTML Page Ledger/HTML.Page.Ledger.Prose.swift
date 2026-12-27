#if Ledger
    public import Cardinal
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public struct Prose: Sendable, Hashable {
            public let words: Cardinal
            public let sentences: Cardinal
            public let syllables: Cardinal
        }
    }

    extension HTML.Page.Ledger.Prose {
        public init(_ page: HTML.Page) {
            self.init(page.blocks.joined(separator: "\n"))
        }

        public init(_ text: String) {
            var words: UInt = 0
            var sentences: UInt = 0
            var syllables: UInt = 0
            var word = ""
            var isSentence = false
            var previous: Unicode.Scalar = " "

            func close() {
                guard !word.isEmpty else { return }
                words &+= 1
                syllables &+= word.syllables
                word = ""
            }

            for scalar in text.unicodeScalars {
                if scalar.isWordStart || (!word.isEmpty && scalar.isWordMark) {
                    if scalar == "\u{20AC}" { close() }
                    word.unicodeScalars.append(scalar)
                    isSentence = true
                } else {
                    close()
                    let isEnd = scalar.properties.isWhitespace && previous.isSentenceEnd
                    if scalar == "\n" || isEnd, isSentence {
                        sentences += 1
                        isSentence = false
                    }
                }
                previous = scalar
            }
            close()
            self.init(
                words: Cardinal(words),
                sentences: Cardinal(sentences + (isSentence ? 1 : 0)),
                syllables: Cardinal(syllables)
            )
        }

        public var ease: Double {
            guard words > 0 else { return 100 }
            let count = Double(UInt(words))
            return 206.835 - 1.015 * count / Double(UInt(sentences)) - 84.6 * Double(UInt(syllables)) / count
        }
    }

    extension Unicode.Scalar {
        fileprivate var isWordStart: Bool {
            switch self {
            case "a"..."z", "A"..."Z", "0"..."9", "\u{20AC}": true
            default: false
            }
        }

        fileprivate var isWordMark: Bool {
            switch self {
            case "'", "\u{2019}", ".", "@", "/", "-": true
            default: false
            }
        }

        fileprivate var isSentenceEnd: Bool {
            switch self {
            case ".", "!", "?", ":": true
            default: false
            }
        }
    }

    extension String {
        fileprivate var syllables: UInt {
            let marks: Set<Character> = [".", "'", "\u{2019}"]
            var letters = lowercased().drop(while: marks.contains)
            while let last = letters.last, marks.contains(last) { letters.removeLast() }
            guard letters.contains(where: { $0.isASCII && $0.isLetter }), !letters.contains("@"), !letters.contains("/")
            else { return 1 }

            var count: UInt = 0
            var isVowel = false
            for letter in letters {
                let isNext = "aeiouy".contains(letter)
                if isNext, !isVowel { count += 1 }
                isVowel = isNext
            }
            let isSilent = letters.hasSuffix("e") && !["le", "ee", "ye"].contains(where: letters.hasSuffix)
            return Swift.max(isSilent && count > 1 ? count - 1 : count, 1)
        }
    }
#endif
