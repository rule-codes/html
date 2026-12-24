#if CSS
    import HTML_CSS
    import HTML_Test_Support
    import Testing
    import W3C_CSS
    import W3C_CSS_Alignment
    import W3C_CSS_Animations
    import W3C_CSS_Backgrounds
    import W3C_CSS_Box_Model
    import W3C_CSS_Cascade
    import W3C_CSS_Color
    import W3C_CSS_Compositing
    import W3C_CSS_Containment
    import W3C_CSS_Display
    import W3C_CSS_Filters
    import W3C_CSS_Flexbox
    import W3C_CSS_Fonts
    import W3C_CSS_Grid
    import W3C_CSS_Images
    import W3C_CSS_Lists
    import W3C_CSS_Logical
    import W3C_CSS_Masking
    import W3C_CSS_Media_Queries
    import W3C_CSS_Multicolumn
    import W3C_CSS_Paged
    import W3C_CSS_Positioning
    import W3C_CSS_Scroll
    import W3C_CSS_Text
    import W3C_CSS_Text_Decoration
    import W3C_CSS_Transforms
    import W3C_CSS_Transitions
    import W3C_CSS_UI
    import W3C_CSS_Values
    import W3C_CSS_Variables
    import W3C_CSS_Visual
    import W3C_CSS_Writing_Modes

    @Suite
    struct `HTML.CSS Tests` {

        @Test
        func `every style modifier from all to borderBlockStartWidth declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.all(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitFontSmoothing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.accentColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.alignContent(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.alignItems(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.alignSelf(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.alignmentBaseline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.anchorName(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animation(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationComposition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationDelay(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationDirection(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationDuration(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationFillMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationIterationCount(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationName(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationPlayState(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationRange(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationRangeEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationRangeStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationTimeline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.animationTimingFunction(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.appearance(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.aspectRatio(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backdropFilter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backfaceVisibility(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.background(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundAttachment(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundBlendMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundClip(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundImage(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundOrigin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundPositionX(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundPositionY(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundRepeat(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.backgroundSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.blockSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.border(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockEndColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockEndStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockEndWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockStartColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockStartStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockStartWidth(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "all:inherit",
                    "-webkit-font-smoothing:inherit",
                    "accent-color:inherit",
                    "align-content:inherit",
                    "align-items:inherit",
                    "align-self:inherit",
                    "alignment-baseline:inherit",
                    "anchor-name:inherit",
                    "animation:inherit",
                    "animation-composition:inherit",
                    "animation-delay:inherit",
                    "animation-direction:inherit",
                    "animation-duration:inherit",
                    "animation-fill-mode:inherit",
                    "animation-iteration-count:inherit",
                    "animation-name:inherit",
                    "animation-play-state:inherit",
                    "animation-range:inherit",
                    "animation-range-end:inherit",
                    "animation-range-start:inherit",
                    "animation-timeline:inherit",
                    "animation-timing-function:inherit",
                    "appearance:inherit",
                    "aspect-ratio:inherit",
                    "backdrop-filter:inherit",
                    "backface-visibility:inherit",
                    "background:inherit",
                    "background-attachment:inherit",
                    "background-blend-mode:inherit",
                    "background-clip:inherit",
                    "background-color:inherit",
                    "background-image:inherit",
                    "background-origin:inherit",
                    "background-position:inherit",
                    "background-position-x:inherit",
                    "background-position-y:inherit",
                    "background-repeat:inherit",
                    "background-size:inherit",
                    "block-size:inherit",
                    "border:inherit",
                    "border-block:inherit",
                    "border-block-color:inherit",
                    "border-block-end:inherit",
                    "border-block-end-color:inherit",
                    "border-block-end-style:inherit",
                    "border-block-end-width:inherit",
                    "border-block-start:inherit",
                    "border-block-start-color:inherit",
                    "border-block-start-style:inherit",
                    "border-block-start-width:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from borderBlockStyle to borderWidth declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.borderBlockStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBlockWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBottom(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBottomColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBottomLeftRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBottomRightRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBottomStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderBottomWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderCollapse(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderEndEndRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderEndStartRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderImage(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderImageOutset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderImageRepeat(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderImageSlice(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderImageSource(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderImageWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineEndColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineEndStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineEndWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineStartColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineStartStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineStartWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderInlineWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderLeft(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderLeftColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderLeftStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderLeftWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderRight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderRightColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderRightStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderRightWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderSpacing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderStartEndRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderStartStartRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderTop(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderTopColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderTopLeftRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderTopRightRadius(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderTopStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderTopWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.borderWidth(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "border-block-style:inherit",
                    "border-block-width:inherit",
                    "border-bottom:inherit",
                    "border-bottom-color:inherit",
                    "border-bottom-left-radius:inherit",
                    "border-bottom-right-radius:inherit",
                    "border-bottom-style:inherit",
                    "border-bottom-width:inherit",
                    "border-collapse:inherit",
                    "border-color:inherit",
                    "border-end-end-radius:inherit",
                    "border-end-start-radius:inherit",
                    "border-image:inherit",
                    "border-image-outset:inherit",
                    "border-image-repeat:inherit",
                    "border-image-slice:inherit",
                    "border-image-source:inherit",
                    "border-image-width:inherit",
                    "border-inline:inherit",
                    "border-inline-color:inherit",
                    "border-inline-end:inherit",
                    "border-inline-end-color:inherit",
                    "border-inline-end-style:inherit",
                    "border-inline-end-width:inherit",
                    "border-inline-start:inherit",
                    "border-inline-start-color:inherit",
                    "border-inline-start-style:inherit",
                    "border-inline-start-width:inherit",
                    "border-inline-style:inherit",
                    "border-inline-width:inherit",
                    "border-left:inherit",
                    "border-left-color:inherit",
                    "border-left-style:inherit",
                    "border-left-width:inherit",
                    "border-radius:inherit",
                    "border-right:inherit",
                    "border-right-color:inherit",
                    "border-right-style:inherit",
                    "border-right-width:inherit",
                    "border-spacing:inherit",
                    "border-start-end-radius:inherit",
                    "border-start-start-radius:inherit",
                    "border-style:inherit",
                    "border-top:inherit",
                    "border-top-color:inherit",
                    "border-top-left-radius:inherit",
                    "border-top-right-radius:inherit",
                    "border-top-style:inherit",
                    "border-top-width:inherit",
                    "border-width:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from bottom to fill declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.bottom(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.boxDecorationBreak(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.boxShadow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.boxSizing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.breakAfter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.breakBefore(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.breakInside(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.captionSide(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.caretColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.clear(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.clip(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.clipPath(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.clipRule(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.color(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.colorInterpolation(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.colorInterpolationFilters(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.colorScheme(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnCount(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnFill(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnGap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnRule(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnRuleColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnRuleStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnRuleWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnSpan(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columnWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.columns(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.contain(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containIntrinsicBlockSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containIntrinsicHeight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containIntrinsicInlineSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containIntrinsicSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containIntrinsicWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containerName(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.containerType(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.content(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.contentVisibility(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.counterIncrement(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.counterReset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.counterSet(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.cursor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.cx(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.cy(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.d(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.direction(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.display(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.dominantBaseline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.emptyCells(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fieldSizing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fill(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "bottom:inherit",
                    "box-decoration-break:inherit",
                    "box-shadow:inherit",
                    "box-sizing:inherit",
                    "break-after:inherit",
                    "break-before:inherit",
                    "break-inside:inherit",
                    "caption-side:inherit",
                    "caret-color:inherit",
                    "clear:inherit",
                    "clip:inherit",
                    "clip-path:inherit",
                    "clip-rule:inherit",
                    "color:inherit",
                    "color-interpolation:inherit",
                    "color-interpolation-filters:inherit",
                    "color-scheme:inherit",
                    "column-count:inherit",
                    "column-fill:inherit",
                    "column-gap:inherit",
                    "column-rule:inherit",
                    "column-rule-color:inherit",
                    "column-rule-style:inherit",
                    "column-rule-width:inherit",
                    "column-span:inherit",
                    "column-width:inherit",
                    "columns:inherit",
                    "contain:inherit",
                    "contain-intrinsic-block-size:inherit",
                    "contain-intrinsic-height:inherit",
                    "contain-intrinsic-inline-size:inherit",
                    "contain-intrinsic-size:inherit",
                    "contain-intrinsic-width:inherit",
                    "container-name:inherit",
                    "container-type:inherit",
                    "content:inherit",
                    "content-visibility:inherit",
                    "counter-increment:inherit",
                    "counter-reset:inherit",
                    "counter-set:inherit",
                    "cursor:inherit",
                    "cx:inherit",
                    "cy:inherit",
                    "d:inherit",
                    "direction:inherit",
                    "display:inherit",
                    "dominant-baseline:inherit",
                    "empty-cells:inherit",
                    "field-sizing:inherit",
                    "fill:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from fillOpacity to gridColumnStart declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.fillOpacity(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fillRule(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.filter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flex(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flexBasis(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flexDirection(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flexFlow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flexGrow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flexShrink(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.flexWrap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.float(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.floodColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.floodOpacity(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.font(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontFamily(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontFeatureSettings(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontKerning(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontLanguageOverride(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontOpticalSizing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontPalette(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSizeAdjust(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSmooth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontStretch(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSynthesis(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSynthesisPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSynthesisSmallCaps(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSynthesisStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontSynthesisWeight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariant(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantAlternates(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantCaps(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantEastAsian(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantEmoji(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantLigatures(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantNumeric(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariantPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontVariationSettings(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.fontWeight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.forcedColorAdjust(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.grid(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridArea(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridAutoColumns(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridAutoFlow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridAutoRows(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridColumn(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridColumnEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridColumnStart(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "fill-opacity:inherit",
                    "fill-rule:inherit",
                    "filter:inherit",
                    "flex:inherit",
                    "flex-basis:inherit",
                    "flex-direction:inherit",
                    "flex-flow:inherit",
                    "flex-grow:inherit",
                    "flex-shrink:inherit",
                    "flex-wrap:inherit",
                    "float:inherit",
                    "flood-color:inherit",
                    "flood-opacity:inherit",
                    "font:inherit",
                    "font-family:inherit",
                    "font-feature-settings:inherit",
                    "font-kerning:inherit",
                    "font-language-override:inherit",
                    "font-optical-sizing:inherit",
                    "font-palette:inherit",
                    "font-size:inherit",
                    "font-size-adjust:inherit",
                    "font-smooth:inherit",
                    "font-stretch:inherit",
                    "font-style:inherit",
                    "font-synthesis:inherit",
                    "font-synthesis-position:inherit",
                    "font-synthesis-small-caps:inherit",
                    "font-synthesis-style:inherit",
                    "font-synthesis-weight:inherit",
                    "font-variant:inherit",
                    "font-variant-alternates:inherit",
                    "font-variant-caps:inherit",
                    "font-variant-east-asian:inherit",
                    "font-variant-emoji:inherit",
                    "font-variant-ligatures:inherit",
                    "font-variant-numeric:inherit",
                    "font-variant-position:inherit",
                    "font-variation-settings:inherit",
                    "font-weight:inherit",
                    "forced-color-adjust:inherit",
                    "gap:inherit",
                    "grid:inherit",
                    "grid-area:inherit",
                    "grid-auto-columns:inherit",
                    "grid-auto-flow:inherit",
                    "grid-auto-rows:inherit",
                    "grid-column:inherit",
                    "grid-column-end:inherit",
                    "grid-column-start:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from gridRow to marginInlineStart declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.gridRow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridRowEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridRowStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridTemplate(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridTemplateAreas(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridTemplateColumns(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.gridTemplateRows(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.hangingPunctuation(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.height(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.hyphenateCharacter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.hyphenateLimitChars(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.hyphens(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.imageOrientation(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.imageRendering(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.imageResolution(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.imeMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.initialLetter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.inlineSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.inset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.insetBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.insetBlockEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.insetBlockStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.insetInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.insetInlineEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.insetInlineStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.interpolateSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.isolation(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.justifyContent(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.justifyItems(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.justifySelf(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.left(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.letterSpacing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.letterSpacingEastAsian(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.lightingColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.lineBreak(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.lineClamp(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.lineHeight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.lineHeightStep(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.listStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.listStyleImage(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.listStylePosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.listStyleType(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.margin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginBlockEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginBlockStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginBottom(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginInlineEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginInlineStart(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "grid-row:inherit",
                    "grid-row-end:inherit",
                    "grid-row-start:inherit",
                    "grid-template:inherit",
                    "grid-template-areas:inherit",
                    "grid-template-columns:inherit",
                    "grid-template-rows:inherit",
                    "hanging-punctuation:inherit",
                    "height:inherit",
                    "hyphenate-character:inherit",
                    "hyphenate-limit-chars:inherit",
                    "hyphens:inherit",
                    "image-orientation:inherit",
                    "image-rendering:inherit",
                    "image-resolution:inherit",
                    "ime-mode:inherit",
                    "initial-letter:inherit",
                    "inline-size:inherit",
                    "inset:inherit",
                    "inset-block:inherit",
                    "inset-block-end:inherit",
                    "inset-block-start:inherit",
                    "inset-inline:inherit",
                    "inset-inline-end:inherit",
                    "inset-inline-start:inherit",
                    "interpolate-size:inherit",
                    "isolation:inherit",
                    "justify-content:inherit",
                    "justify-items:inherit",
                    "justify-self:inherit",
                    "left:inherit",
                    "letter-spacing:inherit",
                    "letter-spacing-east-asian:inherit",
                    "lighting-color:inherit",
                    "line-break:inherit",
                    "line-clamp:inherit",
                    "line-height:inherit",
                    "line-height-step:inherit",
                    "list-style:inherit",
                    "list-style-image:inherit",
                    "list-style-position:inherit",
                    "list-style-type:inherit",
                    "margin:inherit",
                    "margin-block:inherit",
                    "margin-block-end:inherit",
                    "margin-block-start:inherit",
                    "margin-bottom:inherit",
                    "margin-inline:inherit",
                    "margin-inline-end:inherit",
                    "margin-inline-start:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from marginLeft to offsetPosition declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.marginLeft(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginRight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginTop(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marginTrim(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.marker(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.markerEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.markerMid(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.markerStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mask(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorder(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorderMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorderOutset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorderRepeat(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorderSlice(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorderSource(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskBorderWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskClip(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskComposite(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskImage(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskOrigin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskRepeat(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maskType(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mathDepth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mathShift(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mathStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maxBlockSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maxHeight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maxInlineSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.maxWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.minBlockSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.minHeight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.minInlineSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.minWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mixBlendMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mozFloatEdge(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mozForceBrokenImageIcon(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mozImageRegion(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mozOrient(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mozUserFocus(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.mozUserInput(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.objectFit(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.objectPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.offset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.offsetAnchor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.offsetDistance(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.offsetPath(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.offsetPosition(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "margin-left:inherit",
                    "margin-right:inherit",
                    "margin-top:inherit",
                    "margin-trim:inherit",
                    "marker:inherit",
                    "marker-end:inherit",
                    "marker-mid:inherit",
                    "marker-start:inherit",
                    "mask:inherit",
                    "mask-border:inherit",
                    "mask-border-mode:inherit",
                    "mask-border-outset:inherit",
                    "mask-border-repeat:inherit",
                    "mask-border-slice:inherit",
                    "mask-border-source:inherit",
                    "mask-border-width:inherit",
                    "mask-clip:inherit",
                    "mask-composite:inherit",
                    "mask-image:inherit",
                    "mask-mode:inherit",
                    "mask-origin:inherit",
                    "mask-position:inherit",
                    "mask-repeat:inherit",
                    "mask-size:inherit",
                    "mask-type:inherit",
                    "math-depth:inherit",
                    "math-shift:inherit",
                    "math-style:inherit",
                    "max-block-size:inherit",
                    "max-height:inherit",
                    "max-inline-size:inherit",
                    "max-width:inherit",
                    "min-block-size:inherit",
                    "min-height:inherit",
                    "min-inline-size:inherit",
                    "min-width:inherit",
                    "mix-blend-mode:inherit",
                    "-moz-float-edge:inherit",
                    "-moz-force-broken-image-icon:inherit",
                    "-moz-image-region:inherit",
                    "-moz-orient:inherit",
                    "-moz-user-focus:inherit",
                    "-moz-user-input:inherit",
                    "object-fit:inherit",
                    "object-position:inherit",
                    "offset:inherit",
                    "offset-anchor:inherit",
                    "offset-distance:inherit",
                    "offset-path:inherit",
                    "offset-position:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from offsetRotate to positionVisibility declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.offsetRotate(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.opacity(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.order(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.orphans(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.outline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.outlineColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.outlineOffset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.outlineStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.outlineWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowAnchor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowClipMargin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowWrap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowX(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overflowY(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overlay(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overscrollBehavior(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overscrollBehaviorBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overscrollBehaviorInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overscrollBehaviorX(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.overscrollBehaviorY(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.padding(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingBlockEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingBlockStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingBottom(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingInlineEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingInlineStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingLeft(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingRight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paddingTop(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.pageBreakAfter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.pageBreakBefore(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.pageBreakInside(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.paintOrder(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.perspective(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.perspectiveOrigin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.placeContent(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.placeItems(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.placeSelf(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.pointerEvents(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.position(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.positionAnchor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.positionArea(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.positionTryFallbacks(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.positionTryOrder(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.positionVisibility(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "offset-rotate:inherit",
                    "opacity:inherit",
                    "order:inherit",
                    "orphans:inherit",
                    "outline:inherit",
                    "outline-color:inherit",
                    "outline-offset:inherit",
                    "outline-style:inherit",
                    "outline-width:inherit",
                    "overflow:inherit",
                    "overflow-anchor:inherit",
                    "overflow-block:inherit",
                    "overflow-clip-margin:inherit",
                    "overflow-inline:inherit",
                    "overflow-wrap:inherit",
                    "overflow-x:inherit",
                    "overflow-y:inherit",
                    "overlay:inherit",
                    "overscroll-behavior:inherit",
                    "overscroll-behavior-block:inherit",
                    "overscroll-behavior-inline:inherit",
                    "overscroll-behavior-x:inherit",
                    "overscroll-behavior-y:inherit",
                    "padding:inherit",
                    "padding-block:inherit",
                    "padding-block-end:inherit",
                    "padding-block-start:inherit",
                    "padding-bottom:inherit",
                    "padding-inline:inherit",
                    "padding-inline-end:inherit",
                    "padding-inline-start:inherit",
                    "padding-left:inherit",
                    "padding-right:inherit",
                    "padding-top:inherit",
                    "page-break-after:inherit",
                    "page-break-before:inherit",
                    "page-break-inside:inherit",
                    "paint-order:inherit",
                    "perspective:inherit",
                    "perspective-origin:inherit",
                    "place-content:inherit",
                    "place-items:inherit",
                    "place-self:inherit",
                    "pointer-events:inherit",
                    "position:inherit",
                    "position-anchor:inherit",
                    "position-area:inherit",
                    "position-try-fallbacks:inherit",
                    "position-try-order:inherit",
                    "position-visibility:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from printColorAdjust to size declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.printColorAdjust(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.punctuationWrap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.quotes(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.r(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.resize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.right(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.rotate(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.rowGap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.rubyAlign(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.rubyPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.rx(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.ry(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scale(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollBehavior(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMargin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginBlockEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginBlockStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginBottom(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginInlineEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginInlineStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginLeft(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginRight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollMarginTop(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPadding(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingBlock(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingBlockEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingBlockStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingBottom(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingInline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingInlineEnd(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingInlineStart(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingLeft(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingRight(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollPaddingTop(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollSnapAlign(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollSnapStop(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollSnapType(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollTimeline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollTimelineAxis(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollTimelineName(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollbarColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollbarGutter(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.scrollbarWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.shapeImageThreshold(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.shapeMargin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.shapeOutside(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.shapeRendering(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.size(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "print-color-adjust:inherit",
                    "punctuation-wrap:inherit",
                    "quotes:inherit",
                    "r:inherit",
                    "resize:inherit",
                    "right:inherit",
                    "rotate:inherit",
                    "row-gap:inherit",
                    "ruby-align:inherit",
                    "ruby-position:inherit",
                    "rx:inherit",
                    "ry:inherit",
                    "scale:inherit",
                    "scroll-behavior:inherit",
                    "scroll-margin:inherit",
                    "scroll-margin-block:inherit",
                    "scroll-margin-block-end:inherit",
                    "scroll-margin-block-start:inherit",
                    "scroll-margin-bottom:inherit",
                    "scroll-margin-inline:inherit",
                    "scroll-margin-inline-end:inherit",
                    "scroll-margin-inline-start:inherit",
                    "scroll-margin-left:inherit",
                    "scroll-margin-right:inherit",
                    "scroll-margin-top:inherit",
                    "scroll-padding:inherit",
                    "scroll-padding-block:inherit",
                    "scroll-padding-block-end:inherit",
                    "scroll-padding-block-start:inherit",
                    "scroll-padding-bottom:inherit",
                    "scroll-padding-inline:inherit",
                    "scroll-padding-inline-end:inherit",
                    "scroll-padding-inline-start:inherit",
                    "scroll-padding-left:inherit",
                    "scroll-padding-right:inherit",
                    "scroll-padding-top:inherit",
                    "scroll-snap-align:inherit",
                    "scroll-snap-stop:inherit",
                    "scroll-snap-type:inherit",
                    "scroll-timeline:inherit",
                    "scroll-timeline-axis:inherit",
                    "scroll-timeline-name:inherit",
                    "scrollbar-color:inherit",
                    "scrollbar-gutter:inherit",
                    "scrollbar-width:inherit",
                    "shape-image-threshold:inherit",
                    "shape-margin:inherit",
                    "shape-outside:inherit",
                    "shape-rendering:inherit",
                    "size:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from speakAs to top declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.speakAs(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.stopColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.stopOpacity(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.stroke(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeDasharray(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeDashoffset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeLinecap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeLinejoin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeMiterlimit(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeOpacity(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.strokeWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.tabSize(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.tableLayout(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textAlign(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textAlignLast(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textAnchor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textAutospace(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textBox(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textBoxEdge(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textBoxTrim(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textCombineUpright(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecoration(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecorationColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecorationLine(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecorationSkip(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecorationSkipInk(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecorationStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textDecorationThickness(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textEmphasis(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textEmphasisColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textEmphasisPosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textEmphasisStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textIndent(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textJustify(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textKashidaSpace(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textOrientation(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textOverflow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textRendering(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textShadow(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textSizeAdjust(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textSpacing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textSpacingTrim(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textTransform(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textUnderlineOffset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textUnderlinePosition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textWrap(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textWrapMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.textWrapStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.timelineScope(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.top(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "speak-as:inherit",
                    "stop-color:inherit",
                    "stop-opacity:inherit",
                    "stroke:inherit",
                    "stroke-dasharray:inherit",
                    "stroke-dashoffset:inherit",
                    "stroke-linecap:inherit",
                    "stroke-linejoin:inherit",
                    "stroke-miterlimit:inherit",
                    "stroke-opacity:inherit",
                    "stroke-width:inherit",
                    "tab-size:inherit",
                    "table-layout:inherit",
                    "text-align:inherit",
                    "text-align-last:inherit",
                    "text-anchor:inherit",
                    "text-autospace:inherit",
                    "text-box:inherit",
                    "text-box-edge:inherit",
                    "text-box-trim:inherit",
                    "text-combine-upright:inherit",
                    "text-decoration:inherit",
                    "text-decoration-color:inherit",
                    "text-decoration-line:inherit",
                    "text-decoration-skip:inherit",
                    "text-decoration-skip-ink:inherit",
                    "text-decoration-style:inherit",
                    "text-decoration-thickness:inherit",
                    "text-emphasis:inherit",
                    "text-emphasis-color:inherit",
                    "text-emphasis-position:inherit",
                    "text-emphasis-style:inherit",
                    "text-indent:inherit",
                    "text-justify:inherit",
                    "text-kashida-space:inherit",
                    "text-orientation:inherit",
                    "text-overflow:inherit",
                    "text-rendering:inherit",
                    "text-shadow:inherit",
                    "text-size-adjust:inherit",
                    "text-spacing:inherit",
                    "text-spacing-trim:inherit",
                    "text-transform:inherit",
                    "text-underline-offset:inherit",
                    "text-underline-position:inherit",
                    "text-wrap:inherit",
                    "text-wrap-mode:inherit",
                    "text-wrap-style:inherit",
                    "timeline-scope:inherit",
                    "top:inherit",
                ]
            )
        }

        @Test
        func `every style modifier from touchAction to zoom declares its property with the value given`() {
            let css = HTML.Empty().css
            var declared: [String] = []
            declared += css.touchAction(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transform(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transformBox(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transformOrigin(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transformStyle(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transition(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transitionBehavior(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transitionDelay(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transitionDuration(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transitionProperty(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.transitionTimingFunction(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.translate(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.unicodeBidi(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.userModify(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.userSelect(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.vectorEffect(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.verticalAlign(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.viewTimeline(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.viewTimelineAxis(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.viewTimelineInset(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.viewTimelineName(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.viewTransitionName(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.visibility(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitBorderBefore(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitBoxReflect(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitMaskBoxImage(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitMaskComposite(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitMaskPositionX(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitMaskPositionY(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitMaskRepeatX(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitMaskRepeatY(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTapHighlightColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTextFillColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTextSecurity(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTextStroke(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTextStrokeColor(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTextStrokeWidth(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.webkitTouchCallout(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.whiteSpace(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.whiteSpaceCollapse(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.widows(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.width(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.willChange(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.wordBreak(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.wordSpacing(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.writingMode(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.x(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.y(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.zIndex(.global(.inherit)).declared.map(\.declaration.description)
            declared += css.zoom(.global(.inherit)).declared.map(\.declaration.description)

            #expect(
                declared == [
                    "touch-action:inherit",
                    "transform:inherit",
                    "transform-box:inherit",
                    "transform-origin:inherit",
                    "transform-style:inherit",
                    "transition:inherit",
                    "transition-behavior:inherit",
                    "transition-delay:inherit",
                    "transition-duration:inherit",
                    "transition-property:inherit",
                    "transition-timing-function:inherit",
                    "translate:inherit",
                    "unicode-bidi:inherit",
                    "user-modify:inherit",
                    "user-select:inherit",
                    "vector-effect:inherit",
                    "vertical-align:inherit",
                    "view-timeline:inherit",
                    "view-timeline-axis:inherit",
                    "view-timeline-inset:inherit",
                    "view-timeline-name:inherit",
                    "view-transition-name:inherit",
                    "visibility:inherit",
                    "-webkit-border-before:inherit",
                    "-webkit-box-reflect:inherit",
                    "-webkit-mask-box-image:inherit",
                    "-webkit-mask-composite:inherit",
                    "-webkit-mask-position-x:inherit",
                    "-webkit-mask-position-y:inherit",
                    "-webkit-mask-repeat-x:inherit",
                    "-webkit-mask-repeat-y:inherit",
                    "-webkit-tap-highlight-color:inherit",
                    "-webkit-text-fill-color:inherit",
                    "-webkit-text-security:inherit",
                    "-webkit-text-stroke:inherit",
                    "-webkit-text-stroke-color:inherit",
                    "-webkit-text-stroke-width:inherit",
                    "-webkit-touch-callout:inherit",
                    "white-space:inherit",
                    "white-space-collapse:inherit",
                    "widows:inherit",
                    "width:inherit",
                    "will-change:inherit",
                    "word-break:inherit",
                    "word-spacing:inherit",
                    "writing-mode:inherit",
                    "x:inherit",
                    "y:inherit",
                    "z-index:inherit",
                    "zoom:inherit",
                ]
            )
        }
    }
#endif
