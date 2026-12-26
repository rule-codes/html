#if Site
    public import HTML

    extension HTML.Site.Gallery.Card {
        public enum Picture: Sendable, Hashable {
            case code(HTML.Site.Code)
            case mark(Mark)
            case image(String)
        }
    }

    extension HTML.Site.Gallery.Card.Picture {
        public static let lines = 3

        public static func opening(_ code: HTML.Site.Code) -> HTML.Site.Code {
            .init(
                code.text.split(separator: "\n", omittingEmptySubsequences: false).prefix(lines).joined(separator: "\n"),
                lines: code.lines.map { Array($0.prefix(lines)) }
            )
        }
    }

    extension HTML.Site.Gallery.Card.Picture: HTML.View {
        public var body: some HTML.View {
            switch self {
            case .code(let code): HTML.Site.Gallery.Card.Picture.Listed(code: Self.opening(code))
            case .mark(let mark): mark
            case .image(let address): HTML.Site.Gallery.Card.Picture.Framed(address: address)
            }
        }
    }
#endif
