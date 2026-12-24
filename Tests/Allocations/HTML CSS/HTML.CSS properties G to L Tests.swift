#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML_CSS
    import Testing

    extension Allocations {
        @Test func `HTML.CSS properties from g`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.gap(_:)", expected: 1) {
                Benchmark.consume(view.gap(.global(.inherit)))
            }
            Self.record("HTML.CSS.grid(_:)", expected: 1) {
                Benchmark.consume(view.grid(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridArea(_:)", expected: 3) {
                Benchmark.consume(view.gridArea(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridAutoColumns(_:)", expected: 4) {
                Benchmark.consume(view.gridAutoColumns(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridAutoFlow(_:)", expected: 3) {
                Benchmark.consume(view.gridAutoFlow(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridAutoRows(_:)", expected: 3) {
                Benchmark.consume(view.gridAutoRows(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridColumn(_:)", expected: 3) {
                Benchmark.consume(view.gridColumn(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridColumnEnd(_:)", expected: 4) {
                Benchmark.consume(view.gridColumnEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridColumnStart(_:)", expected: 4) {
                Benchmark.consume(view.gridColumnStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridRow(_:)", expected: 3) {
                Benchmark.consume(view.gridRow(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridRowEnd(_:)", expected: 3) {
                Benchmark.consume(view.gridRowEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridRowStart(_:)", expected: 3) {
                Benchmark.consume(view.gridRowStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridTemplate(_:)", expected: 3) {
                Benchmark.consume(view.gridTemplate(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridTemplateAreas(_:)", expected: 4) {
                Benchmark.consume(view.gridTemplateAreas(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridTemplateColumns(_:)", expected: 4) {
                Benchmark.consume(view.gridTemplateColumns(.global(.inherit)))
            }
            Self.record("HTML.CSS.gridTemplateRows(_:)", expected: 4) {
                Benchmark.consume(view.gridTemplateRows(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from h`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.hangingPunctuation(_:)", expected: 4) {
                Benchmark.consume(view.hangingPunctuation(.global(.inherit)))
            }
            Self.record("HTML.CSS.height(_:)", expected: 1) {
                Benchmark.consume(view.height(.global(.inherit)))
            }
            Self.record("HTML.CSS.hyphenateCharacter(_:)", expected: 4) {
                Benchmark.consume(view.hyphenateCharacter(.global(.inherit)))
            }
            Self.record("HTML.CSS.hyphenateLimitChars(_:)", expected: 4) {
                Benchmark.consume(view.hyphenateLimitChars(.global(.inherit)))
            }
            Self.record("HTML.CSS.hyphens(_:)", expected: 1) {
                Benchmark.consume(view.hyphens(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from i`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.imageOrientation(_:)", expected: 4) {
                Benchmark.consume(view.imageOrientation(.global(.inherit)))
            }
            Self.record("HTML.CSS.imageRendering(_:)", expected: 4) {
                Benchmark.consume(view.imageRendering(.global(.inherit)))
            }
            Self.record("HTML.CSS.imageResolution(_:)", expected: 4) {
                Benchmark.consume(view.imageResolution(.global(.inherit)))
            }
            Self.record("HTML.CSS.imeMode(_:)", expected: 3) {
                Benchmark.consume(view.imeMode(.global(.inherit)))
            }
            Self.record("HTML.CSS.initialLetter(_:)", expected: 3) {
                Benchmark.consume(view.initialLetter(.global(.inherit)))
            }
            Self.record("HTML.CSS.inlineSize(_:)", expected: 3) {
                Benchmark.consume(view.inlineSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.inset(_:)", expected: 1) {
                Benchmark.consume(view.inset(.global(.inherit)))
            }
            Self.record("HTML.CSS.insetBlock(_:)", expected: 3) {
                Benchmark.consume(view.insetBlock(.global(.inherit)))
            }
            Self.record("HTML.CSS.insetBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.insetBlockEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.insetBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.insetBlockStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.insetInline(_:)", expected: 3) {
                Benchmark.consume(view.insetInline(.global(.inherit)))
            }
            Self.record("HTML.CSS.insetInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.insetInlineEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.insetInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.insetInlineStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.interpolateSize(_:)", expected: 4) {
                Benchmark.consume(view.interpolateSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.isolation(_:)", expected: 3) {
                Benchmark.consume(view.isolation(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from j`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.justifyContent(_:)", expected: 4) {
                Benchmark.consume(view.justifyContent(.global(.inherit)))
            }
            Self.record("HTML.CSS.justifyItems(_:)", expected: 3) {
                Benchmark.consume(view.justifyItems(.global(.inherit)))
            }
            Self.record("HTML.CSS.justifySelf(_:)", expected: 3) {
                Benchmark.consume(view.justifySelf(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from l`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.left(_:)", expected: 1) {
                Benchmark.consume(view.left(.global(.inherit)))
            }
            Self.record("HTML.CSS.letterSpacing(_:)", expected: 3) {
                Benchmark.consume(view.letterSpacing(.global(.inherit)))
            }
            Self.record("HTML.CSS.letterSpacingEastAsian(_:)", expected: 4) {
                Benchmark.consume(view.letterSpacingEastAsian(.global(.inherit)))
            }
            Self.record("HTML.CSS.lightingColor(_:)", expected: 3) {
                Benchmark.consume(view.lightingColor(.global(.inherit)))
            }
            Self.record("HTML.CSS.lineBreak(_:)", expected: 3) {
                Benchmark.consume(view.lineBreak(.global(.inherit)))
            }
            Self.record("HTML.CSS.lineClamp(_:)", expected: 3) {
                Benchmark.consume(view.lineClamp(.global(.inherit)))
            }
            Self.record("HTML.CSS.lineHeight(_:)", expected: 3) {
                Benchmark.consume(view.lineHeight(.global(.inherit)))
            }
            Self.record("HTML.CSS.lineHeightStep(_:)", expected: 4) {
                Benchmark.consume(view.lineHeightStep(.global(.inherit)))
            }
            Self.record("HTML.CSS.listStyle(_:)", expected: 3) {
                Benchmark.consume(view.listStyle(.global(.inherit)))
            }
            Self.record("HTML.CSS.listStyleImage(_:)", expected: 4) {
                Benchmark.consume(view.listStyleImage(.global(.inherit)))
            }
            Self.record("HTML.CSS.listStylePosition(_:)", expected: 4) {
                Benchmark.consume(view.listStylePosition(.global(.inherit)))
            }
            Self.record("HTML.CSS.listStyleType(_:)", expected: 4) {
                Benchmark.consume(view.listStyleType(.global(.inherit)))
            }
        }
    }
#endif
