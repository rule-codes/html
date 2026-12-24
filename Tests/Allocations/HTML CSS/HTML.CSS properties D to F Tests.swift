#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML_CSS
    import Testing

    extension Allocations {
        @Test func `HTML.CSS properties from d`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.d(_:)", expected: 1) {
                Benchmark.consume(view.d(.global(.inherit)))
            }
            Self.record("HTML.CSS.direction(_:)", expected: 3) {
                Benchmark.consume(view.direction(.global(.inherit)))
            }
            Self.record("HTML.CSS.display(_:)", expected: 1) {
                Benchmark.consume(view.display(.global(.inherit)))
            }
            Self.record("HTML.CSS.dominantBaseline(_:)", expected: 4) {
                Benchmark.consume(view.dominantBaseline(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from e`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.emptyCells(_:)", expected: 3) {
                Benchmark.consume(view.emptyCells(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from f`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.fieldSizing(_:)", expected: 3) {
                Benchmark.consume(view.fieldSizing(.global(.inherit)))
            }
            Self.record("HTML.CSS.fill(_:)", expected: 2) {
                Benchmark.consume(view.fill(.global(.inherit)))
            }
            Self.record("HTML.CSS.fillOpacity(_:)", expected: 3) {
                Benchmark.consume(view.fillOpacity(.global(.inherit)))
            }
            Self.record("HTML.CSS.fillRule(_:)", expected: 3) {
                Benchmark.consume(view.fillRule(.global(.inherit)))
            }
            Self.record("HTML.CSS.filter(_:)", expected: 1) {
                Benchmark.consume(view.filter(.global(.inherit)))
            }
            Self.record("HTML.CSS.flex(_:)", expected: 1) {
                Benchmark.consume(view.flex(.global(.inherit)))
            }
            Self.record("HTML.CSS.flexBasis(_:)", expected: 3) {
                Benchmark.consume(view.flexBasis(.global(.inherit)))
            }
            Self.record("HTML.CSS.flexDirection(_:)", expected: 3) {
                Benchmark.consume(view.flexDirection(.global(.inherit)))
            }
            Self.record("HTML.CSS.flexFlow(_:)", expected: 3) {
                Benchmark.consume(view.flexFlow(.global(.inherit)))
            }
            Self.record("HTML.CSS.flexGrow(_:)", expected: 3) {
                Benchmark.consume(view.flexGrow(.global(.inherit)))
            }
            Self.record("HTML.CSS.flexShrink(_:)", expected: 3) {
                Benchmark.consume(view.flexShrink(.global(.inherit)))
            }
            Self.record("HTML.CSS.flexWrap(_:)", expected: 3) {
                Benchmark.consume(view.flexWrap(.global(.inherit)))
            }
            Self.record("HTML.CSS.float(_:)", expected: 1) {
                Benchmark.consume(view.float(.global(.inherit)))
            }
            Self.record("HTML.CSS.floodColor(_:)", expected: 3) {
                Benchmark.consume(view.floodColor(.global(.inherit)))
            }
            Self.record("HTML.CSS.floodOpacity(_:)", expected: 3) {
                Benchmark.consume(view.floodOpacity(.global(.inherit)))
            }
            Self.record("HTML.CSS.font(_:)", expected: 1) {
                Benchmark.consume(view.font(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontFamily(_:)", expected: 3) {
                Benchmark.consume(view.fontFamily(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontFeatureSettings(_:)", expected: 4) {
                Benchmark.consume(view.fontFeatureSettings(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontKerning(_:)", expected: 3) {
                Benchmark.consume(view.fontKerning(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontLanguageOverride(_:)", expected: 4) {
                Benchmark.consume(view.fontLanguageOverride(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontOpticalSizing(_:)", expected: 4) {
                Benchmark.consume(view.fontOpticalSizing(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontPalette(_:)", expected: 3) {
                Benchmark.consume(view.fontPalette(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSize(_:)", expected: 3) {
                Benchmark.consume(view.fontSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSizeAdjust(_:)", expected: 4) {
                Benchmark.consume(view.fontSizeAdjust(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSmooth(_:)", expected: 3) {
                Benchmark.consume(view.fontSmooth(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontStretch(_:)", expected: 3) {
                Benchmark.consume(view.fontStretch(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontStyle(_:)", expected: 3) {
                Benchmark.consume(view.fontStyle(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSynthesis(_:)", expected: 3) {
                Benchmark.consume(view.fontSynthesis(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSynthesisPosition(_:)", expected: 4) {
                Benchmark.consume(view.fontSynthesisPosition(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSynthesisSmallCaps(_:)", expected: 4) {
                Benchmark.consume(view.fontSynthesisSmallCaps(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSynthesisStyle(_:)", expected: 4) {
                Benchmark.consume(view.fontSynthesisStyle(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontSynthesisWeight(_:)", expected: 4) {
                Benchmark.consume(view.fontSynthesisWeight(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariant(_:)", expected: 3) {
                Benchmark.consume(view.fontVariant(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantAlternates(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantAlternates(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantCaps(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantCaps(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantEastAsian(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantEastAsian(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantEmoji(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantEmoji(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantLigatures(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantLigatures(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantNumeric(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantNumeric(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariantPosition(_:)", expected: 4) {
                Benchmark.consume(view.fontVariantPosition(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontVariationSettings(_:)", expected: 4) {
                Benchmark.consume(view.fontVariationSettings(.global(.inherit)))
            }
            Self.record("HTML.CSS.fontWeight(_:)", expected: 3) {
                Benchmark.consume(view.fontWeight(.global(.inherit)))
            }
            Self.record("HTML.CSS.forcedColorAdjust(_:)", expected: 4) {
                Benchmark.consume(view.forcedColorAdjust(.global(.inherit)))
            }
        }
    }
#endif
