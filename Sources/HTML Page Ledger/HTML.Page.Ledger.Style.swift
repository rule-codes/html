#if Ledger
    public import HTML
    public import HTML_Page

    extension HTML.Page.Ledger {
        public struct Style {
            private var blocks: [Block] = []

            init(_ css: String) {
                var preludes: [String] = []
                var open: [Int] = []
                var written = ""

                for character in Self.uncommented(css) {
                    switch character {
                    case "{":
                        preludes.append(written.tidied)
                        open.append(blocks.count)
                        blocks.append(Block(preludes: preludes))
                        written = ""

                    case ";", "}":
                        if let last = open.last, let declaration = Declaration(written) {
                            blocks[last].declarations.append(declaration)
                        }
                        written = ""
                        guard character == "}", !open.isEmpty else { continue }
                        open.removeLast()
                        preludes.removeLast()

                    default:
                        written.append(character)
                    }
                }
            }
        }
    }

    extension HTML.Page.Ledger.Style {
        private static func uncommented(_ css: String) -> String {
            var rest = Substring(css)
            var text = ""
            while let start = rest.firstRange(of: "/*") {
                text += rest[..<start.lowerBound]
                rest = rest[start.upperBound...]
                guard let end = rest.firstRange(of: "*/") else { return text }
                rest = rest[end.upperBound...]
            }
            return text + rest
        }

        func faults(_ pairs: [Pair]) -> [Fault] {
            contrasts(pairs) + motions
        }

        private func contrasts(_ pairs: [Pair]) -> [Fault] {
            let schemes = blocks.filter { $0.preludes.last == ":root" }.map(\.colors)
            return zip(Scheme.allCases, schemes).flatMap { scheme, colors in
                pairs.compactMap { pair -> Fault? in
                    guard let ink = colors[pair.ink], let paper = colors[pair.paper] else { return nil }
                    let contrast = Contrast(ink, paper)
                    return contrast.ratio < 4.5 ? .contrast(scheme, pair, contrast) : nil
                }
            }
        }

        private var motions: [Fault] {
            Motion.allCases.filter { motion in
                blocks.contains { !$0.isStill && $0.moves(motion) }
            }
            .map { .motion($0) }
        }
    }

    extension HTML.Page.Ledger.Style: Sendable {}
#endif
