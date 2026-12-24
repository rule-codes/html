#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML_CSS
    import Testing

    extension Allocations {
        @Test func `HTML.CSS properties from m`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.margin(_:)", expected: 1) {
                Benchmark.consume(view.margin(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginBlock(_:)", expected: 3) {
                Benchmark.consume(view.marginBlock(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.marginBlockEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.marginBlockStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginBottom(_:)", expected: 3) {
                Benchmark.consume(view.marginBottom(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginInline(_:)", expected: 3) {
                Benchmark.consume(view.marginInline(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.marginInlineEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.marginInlineStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginLeft(_:)", expected: 3) {
                Benchmark.consume(view.marginLeft(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginRight(_:)", expected: 3) {
                Benchmark.consume(view.marginRight(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginTop(_:)", expected: 3) {
                Benchmark.consume(view.marginTop(.global(.inherit)))
            }
            Self.record("HTML.CSS.marginTrim(_:)", expected: 3) {
                Benchmark.consume(view.marginTrim(.global(.inherit)))
            }
            Self.record("HTML.CSS.marker(_:)", expected: 1) {
                Benchmark.consume(view.marker(.global(.inherit)))
            }
            Self.record("HTML.CSS.markerEnd(_:)", expected: 3) {
                Benchmark.consume(view.markerEnd(.global(.inherit)))
            }
            Self.record("HTML.CSS.markerMid(_:)", expected: 3) {
                Benchmark.consume(view.markerMid(.global(.inherit)))
            }
            Self.record("HTML.CSS.markerStart(_:)", expected: 3) {
                Benchmark.consume(view.markerStart(.global(.inherit)))
            }
            Self.record("HTML.CSS.mask(_:)", expected: 1) {
                Benchmark.consume(view.mask(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorder(_:)", expected: 3) {
                Benchmark.consume(view.maskBorder(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorderMode(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderMode(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorderOutset(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderOutset(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorderRepeat(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderRepeat(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorderSlice(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderSlice(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorderSource(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderSource(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskBorderWidth(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderWidth(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskClip(_:)", expected: 3) {
                Benchmark.consume(view.maskClip(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskComposite(_:)", expected: 3) {
                Benchmark.consume(view.maskComposite(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskImage(_:)", expected: 3) {
                Benchmark.consume(view.maskImage(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskMode(_:)", expected: 3) {
                Benchmark.consume(view.maskMode(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskOrigin(_:)", expected: 3) {
                Benchmark.consume(view.maskOrigin(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskPosition(_:)", expected: 3) {
                Benchmark.consume(view.maskPosition(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskRepeat(_:)", expected: 3) {
                Benchmark.consume(view.maskRepeat(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskSize(_:)", expected: 3) {
                Benchmark.consume(view.maskSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.maskType(_:)", expected: 3) {
                Benchmark.consume(view.maskType(.global(.inherit)))
            }
            Self.record("HTML.CSS.mathDepth(_:)", expected: 3) {
                Benchmark.consume(view.mathDepth(.global(.inherit)))
            }
            Self.record("HTML.CSS.mathShift(_:)", expected: 3) {
                Benchmark.consume(view.mathShift(.global(.inherit)))
            }
            Self.record("HTML.CSS.mathStyle(_:)", expected: 3) {
                Benchmark.consume(view.mathStyle(.global(.inherit)))
            }
            Self.record("HTML.CSS.maxBlockSize(_:)", expected: 3) {
                Benchmark.consume(view.maxBlockSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.maxHeight(_:)", expected: 3) {
                Benchmark.consume(view.maxHeight(.global(.inherit)))
            }
            Self.record("HTML.CSS.maxInlineSize(_:)", expected: 4) {
                Benchmark.consume(view.maxInlineSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.maxWidth(_:)", expected: 3) {
                Benchmark.consume(view.maxWidth(.global(.inherit)))
            }
            Self.record("HTML.CSS.minBlockSize(_:)", expected: 3) {
                Benchmark.consume(view.minBlockSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.minHeight(_:)", expected: 3) {
                Benchmark.consume(view.minHeight(.global(.inherit)))
            }
            Self.record("HTML.CSS.minInlineSize(_:)", expected: 4) {
                Benchmark.consume(view.minInlineSize(.global(.inherit)))
            }
            Self.record("HTML.CSS.minWidth(_:)", expected: 3) {
                Benchmark.consume(view.minWidth(.global(.inherit)))
            }
            Self.record("HTML.CSS.mixBlendMode(_:)", expected: 3) {
                Benchmark.consume(view.mixBlendMode(.global(.inherit)))
            }
            Self.record("HTML.CSS.mozFloatEdge(_:)", expected: 4) {
                Benchmark.consume(view.mozFloatEdge(.global(.inherit)))
            }
            Self.record("HTML.CSS.mozForceBrokenImageIcon(_:)", expected: 4) {
                Benchmark.consume(view.mozForceBrokenImageIcon(.global(.inherit)))
            }
            Self.record("HTML.CSS.mozImageRegion(_:)", expected: 4) {
                Benchmark.consume(view.mozImageRegion(.global(.inherit)))
            }
            Self.record("HTML.CSS.mozOrient(_:)", expected: 3) {
                Benchmark.consume(view.mozOrient(.global(.inherit)))
            }
            Self.record("HTML.CSS.mozUserFocus(_:)", expected: 4) {
                Benchmark.consume(view.mozUserFocus(.global(.inherit)))
            }
            Self.record("HTML.CSS.mozUserInput(_:)", expected: 4) {
                Benchmark.consume(view.mozUserInput(.global(.inherit)))
            }
        }

        @Test func `HTML.CSS properties from o`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.objectFit(_:)", expected: 3) {
                Benchmark.consume(view.objectFit(.global(.inherit)))
            }
            Self.record("HTML.CSS.objectPosition(_:)", expected: 4) {
                Benchmark.consume(view.objectPosition(.global(.inherit)))
            }
            Self.record("HTML.CSS.offset(_:)", expected: 1) {
                Benchmark.consume(view.offset(.global(.inherit)))
            }
            Self.record("HTML.CSS.offsetAnchor(_:)", expected: 3) {
                Benchmark.consume(view.offsetAnchor(.global(.inherit)))
            }
            Self.record("HTML.CSS.offsetDistance(_:)", expected: 4) {
                Benchmark.consume(view.offsetDistance(.global(.inherit)))
            }
            Self.record("HTML.CSS.offsetPath(_:)", expected: 3) {
                Benchmark.consume(view.offsetPath(.global(.inherit)))
            }
            Self.record("HTML.CSS.offsetPosition(_:)", expected: 4) {
                Benchmark.consume(view.offsetPosition(.global(.inherit)))
            }
            Self.record("HTML.CSS.offsetRotate(_:)", expected: 3) {
                Benchmark.consume(view.offsetRotate(.global(.inherit)))
            }
            Self.record("HTML.CSS.opacity(_:)", expected: 1) {
                Benchmark.consume(view.opacity(.global(.inherit)))
            }
            Self.record("HTML.CSS.order(_:)", expected: 1) {
                Benchmark.consume(view.order(.global(.inherit)))
            }
            Self.record("HTML.CSS.orphans(_:)", expected: 1) {
                Benchmark.consume(view.orphans(.global(.inherit)))
            }
            Self.record("HTML.CSS.outline(_:)", expected: 1) {
                Benchmark.consume(view.outline(.global(.inherit)))
            }
            Self.record("HTML.CSS.outlineColor(_:)", expected: 3) {
                Benchmark.consume(view.outlineColor(.global(.inherit)))
            }
            Self.record("HTML.CSS.outlineOffset(_:)", expected: 3) {
                Benchmark.consume(view.outlineOffset(.global(.inherit)))
            }
            Self.record("HTML.CSS.outlineStyle(_:)", expected: 3) {
                Benchmark.consume(view.outlineStyle(.global(.inherit)))
            }
            Self.record("HTML.CSS.outlineWidth(_:)", expected: 3) {
                Benchmark.consume(view.outlineWidth(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflow(_:)", expected: 3) {
                Benchmark.consume(view.overflow(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowAnchor(_:)", expected: 4) {
                Benchmark.consume(view.overflowAnchor(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowBlock(_:)", expected: 3) {
                Benchmark.consume(view.overflowBlock(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowClipMargin(_:)", expected: 4) {
                Benchmark.consume(view.overflowClipMargin(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowInline(_:)", expected: 4) {
                Benchmark.consume(view.overflowInline(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowWrap(_:)", expected: 3) {
                Benchmark.consume(view.overflowWrap(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowX(_:)", expected: 3) {
                Benchmark.consume(view.overflowX(.global(.inherit)))
            }
            Self.record("HTML.CSS.overflowY(_:)", expected: 3) {
                Benchmark.consume(view.overflowY(.global(.inherit)))
            }
            Self.record("HTML.CSS.overlay(_:)", expected: 1) {
                Benchmark.consume(view.overlay(.global(.inherit)))
            }
            Self.record("HTML.CSS.overscrollBehavior(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehavior(.global(.inherit)))
            }
            Self.record("HTML.CSS.overscrollBehaviorBlock(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorBlock(.global(.inherit)))
            }
            Self.record("HTML.CSS.overscrollBehaviorInline(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorInline(.global(.inherit)))
            }
            Self.record("HTML.CSS.overscrollBehaviorX(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorX(.global(.inherit)))
            }
            Self.record("HTML.CSS.overscrollBehaviorY(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorY(.global(.inherit)))
            }
        }
    }
#endif
