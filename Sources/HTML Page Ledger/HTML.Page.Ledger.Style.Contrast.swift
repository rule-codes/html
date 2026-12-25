#if Ledger
    import Color
    public import HTML
    public import HTML_Page
    public import IEC
    public import IEC_61966
    public import IEC_61966_2_1

    extension HTML.Page.Ledger.Style {
        public struct Contrast: Sendable, Hashable {
            public let ratio: Double
        }
    }

    extension HTML.Page.Ledger.Style.Contrast {
        public init(_ ink: IEC.`61966`.`2`.`1`.SRGB, _ paper: IEC.`61966`.`2`.`1`.SRGB) {
            let first = Self.luminance(ink)
            let second = Self.luminance(paper)
            self.init(ratio: (Swift.max(first, second) + 0.05) / (Swift.min(first, second) + 0.05))
        }

        private static func luminance(_ color: IEC.`61966`.`2`.`1`.SRGB) -> Double {
            let linear = color.linear
            return Color.luminance(red: linear.r.value, green: linear.g.value, blue: linear.b.value)
        }
    }

    extension HTML.Page.Ledger.Style.Contrast: CustomStringConvertible {
        public var description: String {
            let hundredths = Int((ratio * 100).rounded())
            let rest = hundredths % 100
            return "\(hundredths / 100).\(rest < 10 ? "0" : "")\(rest)"
        }
    }
#endif
