#if CSS
    public import CSS
    public import CSS_Theming
    public import HTML
    public import W3C_CSS
    public import W3C_CSS_Alignment
    public import W3C_CSS_Animations
    public import W3C_CSS_Backgrounds
    public import W3C_CSS_Box_Model
    public import W3C_CSS_Cascade
    public import W3C_CSS_Color
    public import W3C_CSS_Compositing
    public import W3C_CSS_Containment
    public import W3C_CSS_Display
    public import W3C_CSS_Filters
    public import W3C_CSS_Flexbox
    public import W3C_CSS_Fonts
    public import W3C_CSS_Grid
    public import W3C_CSS_Images
    public import W3C_CSS_Lists
    public import W3C_CSS_Logical
    public import W3C_CSS_Masking
    public import W3C_CSS_Media_Queries
    public import W3C_CSS_Multicolumn
    public import W3C_CSS_Paged
    public import W3C_CSS_Positioning
    public import W3C_CSS_Scroll
    public import W3C_CSS_Text
    public import W3C_CSS_Text_Decoration
    public import W3C_CSS_Transforms
    public import W3C_CSS_Transitions
    public import W3C_CSS_UI
    public import W3C_CSS_Values
    public import W3C_CSS_Variables
    public import W3C_CSS_Visual
    public import W3C_CSS_Writing_Modes

    extension HTML {
        @frozen public struct CSS<Base: HTML.View>: HTML.View {
            public let base: Base

            @inlinable
            public init(base: Base) {
                self.base = base
            }
        }
    }

    extension HTML.CSS: Sendable where Base: Sendable {}

    extension HTML.CSS {

        @inlinable
        package func styled<P: W3C.CSS.Property>(
            _ property: P?
        ) -> HTML.CSS<HTML.Styled<Base, P>> {
            HTML.CSS<HTML.Styled<Base, P>>(base: base.inline(style: property))
        }

        @inlinable
        @discardableResult
        public func inlineStyle<P: W3C.CSS.Property>(
            _ property: P?
        ) -> HTML.CSS<HTML.Styled<Base, P>> {
            styled(property)
        }

        @inlinable
        @discardableResult
        @HTML.Style.Builder
        public func inlineStyle(
            _ property: String,
            _ value: String?
        ) -> HTML.CSS<some HTML.View> {
            if let value {
                HTML.CSS<HTML.Styled<Base, HTML.Style.Named>>(
                    base: base.inline(style: HTML.Style.Named(property, value))
                )
            } else {
                base
            }

        }
    }

    extension HTML.CSS {

        @inlinable
        public var body: Base {
            base
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func all(
            _ all: W3C.CSS.All
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.All>> {
            styled(all)
        }
    }

    extension HTML.CSS {
        public func important<Content, P: W3C.CSS.Property>() -> HTML.CSS<HTML.Styled<Content, W3C.CSS.Important<P>>>
        where Base == HTML.Styled<Content, P> {
            HTML.CSS<Content>(base: base.content.value).styled(base.property?.important)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func set<Value: CustomStringConvertible>(
            _ variable: W3C.CSS.Variable<Value>,
            _ value: Value
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Variable<Value>.Assignment>> {
            styled(variable.assignment(value))
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkit<Prefixed: W3C.CSS.Property>(
            _ value: Prefixed
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Webkit<Prefixed>>> {
            styled(W3C.CSS.Webkit(value))
        }

        @discardableResult
        public func webkitFontSmoothing(
            _ value: W3C.CSS.WebkitFontSmoothing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitFontSmoothing>> {
            styled(value)
        }
    }

    extension HTML.CSS {

        @inlinable
        public func media<Result: HTML.View>(
            _ media: W3C.CSS.Media?,
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            let atRule = media.map { HTML.Style.Rule.At.Media($0) }
            let newContext = HTML.Style.Rule.Context.current.merging(with: .init(atRule: atRule))
            return HTML.CSS<Result>(
                base: newContext.scoped { content(self) }
            )
        }

        @inlinable
        public func dark<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            media(.prefersColorScheme(.dark), content)
        }

        @inlinable
        public func light<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            media(.prefersColorScheme(.light), content)
        }

        @inlinable
        public func print<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            media(.print, content)
        }

        @inlinable
        public func screen<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            media(.screen, content)
        }

        @inlinable
        public func desktop<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            media(.desktop, content)
        }

        @inlinable
        public func mobile<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            media(.mobile, content)
        }
    }

    extension HTML.CSS {

        @inlinable
        public func pseudo<Result: HTML.View>(
            _ pseudo: HTML.Pseudo?,
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            let newContext = HTML.Style.Rule.Context.current.merging(with: .init(pseudo: pseudo))
            return HTML.CSS<Result>(
                base: newContext.scoped { content(self) }
            )
        }

        @inlinable
        public func hover<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.hover, content)
        }

        @inlinable
        public func focus<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.focus, content)
        }

        @inlinable
        public func active<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.active, content)
        }

        @inlinable
        public func disabled<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.disabled, content)
        }

        @inlinable
        public func visited<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.visited, content)
        }

        @inlinable
        public func firstChild<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.firstChild, content)
        }

        @inlinable
        public func lastChild<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.lastChild, content)
        }

        @inlinable
        public func checked<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.checked, content)
        }

        @inlinable
        public func placeholderShown<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.placeholderShown, content)
        }

        @inlinable
        public func before<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.before, content)
        }

        @inlinable
        public func after<Result: HTML.View>(
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            pseudo(.after, content)
        }
    }

    extension HTML.CSS {

        @inlinable
        public func selector<Result: HTML.View>(
            _ selector: HTML.Selector?,
            @HTML.Builder _ content: (HTML.CSS<Base>) -> Result
        ) -> HTML.CSS<Result> {
            let newContext = HTML.Style.Rule.Context.current.merging(with: .init(selector: selector))
            return HTML.CSS<Result>(
                base: newContext.scoped { content(self) }
            )
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        public func dark<Content: HTML.View, P: W3C.CSS.Property>(
            _ property: P
        ) -> HTML.CSS<some HTML.View> where Base == HTML.Styled<Content, P> {

            self.dark { _ in self.base.inline(style: property) }
        }

        @discardableResult
        @inlinable
        public func light<Content: HTML.View, P: W3C.CSS.Property>(
            _ property: P
        ) -> HTML.CSS<some HTML.View> where Base == HTML.Styled<Content, P> {
            self.light { _ in self.base.inline(style: property) }
        }

        @discardableResult
        @inlinable
        public func hover<Content: HTML.View, P: W3C.CSS.Property>(
            _ property: P
        ) -> HTML.CSS<some HTML.View> where Base == HTML.Styled<Content, P> {
            self.hover { _ in self.base.inline(style: property) }
        }

        @discardableResult
        @inlinable
        public func focus<Content: HTML.View, P: W3C.CSS.Property>(
            _ property: P
        ) -> HTML.CSS<some HTML.View> where Base == HTML.Styled<Content, P> {
            self.focus { _ in self.base.inline(style: property) }
        }

        @discardableResult
        @inlinable
        public func active<Content: HTML.View, P: W3C.CSS.Property>(
            _ property: P
        ) -> HTML.CSS<some HTML.View> where Base == HTML.Styled<Content, P> {
            self.active { _ in self.base.inline(style: property) }
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func accentColor(
            _ accentColor: W3C.CSS.AccentColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AccentColor>> {
            styled(accentColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func alignContent(
            _ alignContent: W3C.CSS.AlignContent
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AlignContent>> {
            styled(alignContent)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func alignItems(
            _ alignItems: W3C.CSS.AlignItems
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AlignItems>> {
            styled(alignItems)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func alignSelf(
            _ alignSelf: W3C.CSS.AlignSelf
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AlignSelf>> {
            styled(alignSelf)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func alignmentBaseline(
            _ alignmentBaseline: W3C.CSS.AlignmentBaseline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AlignmentBaseline>> {
            styled(alignmentBaseline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func anchorName(
            _ anchorName: W3C.CSS.AnchorName
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnchorName>> {
            styled(anchorName)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animation(
            _ animation: W3C.CSS.Animation
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Animation>> {
            styled(animation)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationComposition(
            _ animationComposition: W3C.CSS.AnimationComposition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationComposition>> {
            styled(animationComposition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationDelay(
            _ animationDelay: W3C.CSS.AnimationDelay
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationDelay>> {
            styled(animationDelay)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationDirection(
            _ animationDirection: W3C.CSS.AnimationDirection
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationDirection>> {
            styled(animationDirection)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationDuration(
            _ animationDuration: W3C.CSS.AnimationDuration
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationDuration>> {
            styled(animationDuration)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationFillMode(
            _ animationFillMode: W3C.CSS.AnimationFillMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationFillMode>> {
            styled(animationFillMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationIterationCount(
            _ animationIterationCount: W3C.CSS.AnimationIterationCount
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationIterationCount>> {
            styled(animationIterationCount)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationName(
            _ animationName: W3C.CSS.AnimationName
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationName>> {
            styled(animationName)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationPlayState(
            _ animationPlayState: W3C.CSS.AnimationPlayState
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationPlayState>> {
            styled(animationPlayState)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationRange(
            _ animationRange: W3C.CSS.AnimationRange
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationRange>> {
            styled(animationRange)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationRangeEnd(
            _ animationRangeEnd: W3C.CSS.AnimationRangeEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationRangeEnd>> {
            styled(animationRangeEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationRangeStart(
            _ animationRangeStart: W3C.CSS.AnimationRangeStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationRangeStart>> {
            styled(animationRangeStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationTimeline(
            _ animationTimeline: W3C.CSS.AnimationTimeline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationTimeline>> {
            styled(animationTimeline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func animationTimingFunction(
            _ animationTimingFunction: W3C.CSS.AnimationTimingFunction
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AnimationTimingFunction>> {
            styled(animationTimingFunction)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func appearance(
            _ appearance: W3C.CSS.Appearance
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Appearance>> {
            styled(appearance)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func aspectRatio(
            _ aspectRatio: W3C.CSS.AspectRatio
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AspectRatio>> {
            styled(aspectRatio)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backdropFilter(
            _ backdropFilter: W3C.CSS.BackdropFilter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackdropFilter>> {
            styled(backdropFilter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backfaceVisibility(
            _ backfaceVisibility: W3C.CSS.BackfaceVisibility
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackfaceVisibility>> {
            styled(backfaceVisibility)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func background(
            _ background: W3C.CSS.Background
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Background>> {
            styled(background)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundAttachment(
            _ backgroundAttachment: W3C.CSS.BackgroundAttachment
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundAttachment>> {
            styled(backgroundAttachment)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundBlendMode(
            _ backgroundBlendMode: W3C.CSS.BackgroundBlendMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundBlendMode>> {
            styled(backgroundBlendMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundClip(
            _ backgroundClip: W3C.CSS.BackgroundClip
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundClip>> {
            styled(backgroundClip)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundColor(
            _ backgroundColor: W3C.CSS.BackgroundColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundColor>> {
            styled(backgroundColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundImage(
            _ backgroundImage: W3C.CSS.BackgroundImage
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundImage>> {
            styled(backgroundImage)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundOrigin(
            _ backgroundOrigin: W3C.CSS.BackgroundOrigin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundOrigin>> {
            styled(backgroundOrigin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundPosition(
            _ backgroundPosition: W3C.CSS.BackgroundPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundPosition>> {
            styled(backgroundPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundPositionX(
            _ backgroundPositionX: W3C.CSS.BackgroundPositionX
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundPositionX>> {
            styled(backgroundPositionX)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundPositionY(
            _ backgroundPositionY: W3C.CSS.BackgroundPositionY
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundPositionY>> {
            styled(backgroundPositionY)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundRepeat(
            _ backgroundRepeat: W3C.CSS.BackgroundRepeat
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundRepeat>> {
            styled(backgroundRepeat)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func backgroundSize(
            _ backgroundSize: W3C.CSS.BackgroundSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundSize>> {
            styled(backgroundSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func blockSize(
            _ blockSize: W3C.CSS.BlockSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BlockSize>> {
            styled(blockSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func border(
            _ border: W3C.CSS.Border
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Border>> {
            styled(border)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlock(
            _ borderBlock: W3C.CSS.BorderBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlock>> {
            styled(borderBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockColor(
            _ borderBlockColor: W3C.CSS.BorderBlockColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockColor>> {
            styled(borderBlockColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockEnd(
            _ borderBlockEnd: W3C.CSS.BorderBlockEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockEnd>> {
            styled(borderBlockEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockEndColor(
            _ borderBlockEndColor: W3C.CSS.BorderBlockEndColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockEndColor>> {
            styled(borderBlockEndColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockEndStyle(
            _ borderBlockEndStyle: W3C.CSS.BorderBlockEndStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockEndStyle>> {
            styled(borderBlockEndStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockEndWidth(
            _ borderBlockEndWidth: W3C.CSS.BorderBlockEndWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockEndWidth>> {
            styled(borderBlockEndWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockStart(
            _ borderBlockStart: W3C.CSS.BorderBlockStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStart>> {
            styled(borderBlockStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockStartColor(
            _ borderBlockStartColor: W3C.CSS.BorderBlockStartColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStartColor>> {
            styled(borderBlockStartColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockStartStyle(
            _ borderBlockStartStyle: W3C.CSS.BorderBlockStartStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStartStyle>> {
            styled(borderBlockStartStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockStartWidth(
            _ borderBlockStartWidth: W3C.CSS.BorderBlockStartWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStartWidth>> {
            styled(borderBlockStartWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockStyle(
            _ borderBlockStyle: W3C.CSS.BorderBlockStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStyle>> {
            styled(borderBlockStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBlockWidth(
            _ borderBlockWidth: W3C.CSS.BorderBlockWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockWidth>> {
            styled(borderBlockWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBottom(
            _ borderBottom: W3C.CSS.BorderBottom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottom>> {
            styled(borderBottom)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBottomColor(
            _ borderBottomColor: W3C.CSS.BorderBottomColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomColor>> {
            styled(borderBottomColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBottomLeftRadius(
            _ borderBottomLeftRadius: W3C.CSS.BorderBottomLeftRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomLeftRadius>> {
            styled(borderBottomLeftRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBottomRightRadius(
            _ borderBottomRightRadius: W3C.CSS.BorderBottomRightRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomRightRadius>> {
            styled(borderBottomRightRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBottomStyle(
            _ borderBottomStyle: W3C.CSS.BorderBottomStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomStyle>> {
            styled(borderBottomStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderBottomWidth(
            _ borderBottomWidth: W3C.CSS.BorderBottomWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomWidth>> {
            styled(borderBottomWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderCollapse(
            _ borderCollapse: W3C.CSS.BorderCollapse
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderCollapse>> {
            styled(borderCollapse)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderColor(
            _ borderColor: W3C.CSS.BorderColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderColor>> {
            styled(borderColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderEndEndRadius(
            _ borderEndEndRadius: W3C.CSS.BorderEndEndRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderEndEndRadius>> {
            styled(borderEndEndRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderEndStartRadius(
            _ borderEndStartRadius: W3C.CSS.BorderEndStartRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderEndStartRadius>> {
            styled(borderEndStartRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderImage(
            _ borderImage: W3C.CSS.BorderImage
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderImage>> {
            styled(borderImage)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderImageOutset(
            _ borderImageOutset: W3C.CSS.BorderImageOutset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderImageOutset>> {
            styled(borderImageOutset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderImageRepeat(
            _ borderImageRepeat: W3C.CSS.BorderImageRepeat
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderImageRepeat>> {
            styled(borderImageRepeat)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderImageSlice(
            _ borderImageSlice: W3C.CSS.BorderImageSlice
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderImageSlice>> {
            styled(borderImageSlice)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderImageSource(
            _ borderImageSource: W3C.CSS.BorderImageSource
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderImageSource>> {
            styled(borderImageSource)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderImageWidth(
            _ borderImageWidth: W3C.CSS.BorderImageWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderImageWidth>> {
            styled(borderImageWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInline(
            _ borderInline: W3C.CSS.BorderInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInline>> {
            styled(borderInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineColor(
            _ borderInlineColor: W3C.CSS.BorderInlineColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineColor>> {
            styled(borderInlineColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineEnd(
            _ borderInlineEnd: W3C.CSS.BorderInlineEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineEnd>> {
            styled(borderInlineEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineEndColor(
            _ borderInlineEndColor: W3C.CSS.BorderInlineEndColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineEndColor>> {
            styled(borderInlineEndColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineEndStyle(
            _ borderInlineEndStyle: W3C.CSS.BorderInlineEndStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineEndStyle>> {
            styled(borderInlineEndStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineEndWidth(
            _ borderInlineEndWidth: W3C.CSS.BorderInlineEndWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineEndWidth>> {
            styled(borderInlineEndWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineStart(
            _ borderInlineStart: W3C.CSS.BorderInlineStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStart>> {
            styled(borderInlineStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineStartColor(
            _ borderInlineStartColor: W3C.CSS.BorderInlineStartColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStartColor>> {
            styled(borderInlineStartColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineStartStyle(
            _ borderInlineStartStyle: W3C.CSS.BorderInlineStartStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStartStyle>> {
            styled(borderInlineStartStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineStartWidth(
            _ borderInlineStartWidth: W3C.CSS.BorderInlineStartWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStartWidth>> {
            styled(borderInlineStartWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineStyle(
            _ borderInlineStyle: W3C.CSS.BorderInlineStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStyle>> {
            styled(borderInlineStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderInlineWidth(
            _ borderInlineWidth: W3C.CSS.BorderInlineWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineWidth>> {
            styled(borderInlineWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderLeft(
            _ borderLeft: W3C.CSS.BorderLeft
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderLeft>> {
            styled(borderLeft)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderLeftColor(
            _ borderLeftColor: W3C.CSS.BorderLeftColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderLeftColor>> {
            styled(borderLeftColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderLeftStyle(
            _ borderLeftStyle: W3C.CSS.BorderLeftStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderLeftStyle>> {
            styled(borderLeftStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderLeftWidth(
            _ borderLeftWidth: W3C.CSS.BorderLeftWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderLeftWidth>> {
            styled(borderLeftWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderRadius(
            _ borderRadius: W3C.CSS.BorderRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRadius>> {
            styled(borderRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderRight(
            _ borderRight: W3C.CSS.BorderRight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRight>> {
            styled(borderRight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderRightColor(
            _ borderRightColor: W3C.CSS.BorderRightColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRightColor>> {
            styled(borderRightColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderRightStyle(
            _ borderRightStyle: W3C.CSS.BorderRightStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRightStyle>> {
            styled(borderRightStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderRightWidth(
            _ borderRightWidth: W3C.CSS.BorderRightWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRightWidth>> {
            styled(borderRightWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderSpacing(
            _ borderSpacing: W3C.CSS.BorderSpacing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderSpacing>> {
            styled(borderSpacing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderStartEndRadius(
            _ borderStartEndRadius: W3C.CSS.BorderStartEndRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderStartEndRadius>> {
            styled(borderStartEndRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderStartStartRadius(
            _ borderStartStartRadius: W3C.CSS.BorderStartStartRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderStartStartRadius>> {
            styled(borderStartStartRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderStyle(
            _ borderStyle: W3C.CSS.BorderStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderStyle>> {
            styled(borderStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderTop(
            _ borderTop: W3C.CSS.BorderTop
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTop>> {
            styled(borderTop)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderTopColor(
            _ borderTopColor: W3C.CSS.BorderTopColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopColor>> {
            styled(borderTopColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderTopLeftRadius(
            _ borderTopLeftRadius: W3C.CSS.BorderTopLeftRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopLeftRadius>> {
            styled(borderTopLeftRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderTopRightRadius(
            _ borderTopRightRadius: W3C.CSS.BorderTopRightRadius
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopRightRadius>> {
            styled(borderTopRightRadius)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderTopStyle(
            _ borderTopStyle: W3C.CSS.BorderTopStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopStyle>> {
            styled(borderTopStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderTopWidth(
            _ borderTopWidth: W3C.CSS.BorderTopWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopWidth>> {
            styled(borderTopWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func borderWidth(
            _ borderWidth: W3C.CSS.BorderWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderWidth>> {
            styled(borderWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func bottom(
            _ bottom: W3C.CSS.Bottom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Bottom>> {
            styled(bottom)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func boxDecorationBreak(
            _ boxDecorationBreak: W3C.CSS.BoxDecorationBreak
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BoxDecorationBreak>> {
            styled(boxDecorationBreak)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func boxShadow(
            _ boxShadow: W3C.CSS.BoxShadow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BoxShadow>> {
            styled(boxShadow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func boxSizing(
            _ boxSizing: W3C.CSS.BoxSizing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BoxSizing>> {
            styled(boxSizing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func breakAfter(
            _ breakAfter: W3C.CSS.BreakAfter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BreakAfter>> {
            styled(breakAfter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func breakBefore(
            _ breakBefore: W3C.CSS.BreakBefore
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BreakBefore>> {
            styled(breakBefore)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func breakInside(
            _ breakInside: W3C.CSS.BreakInside
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BreakInside>> {
            styled(breakInside)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func captionSide(
            _ captionSide: W3C.CSS.CaptionSide
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CaptionSide>> {
            styled(captionSide)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func caretColor(
            _ caretColor: W3C.CSS.CaretColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CaretColor>> {
            styled(caretColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func clear(
            _ clear: W3C.CSS.Clear
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Clear>> {
            styled(clear)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func clip(
            _ clip: W3C.CSS.Clip
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Clip>> {
            styled(clip)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func clipPath(
            _ clipPath: W3C.CSS.ClipPath
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ClipPath>> {
            styled(clipPath)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func clipRule(
            _ clipRule: W3C.CSS.ClipRule
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ClipRule>> {
            styled(clipRule)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func color(
            _ color: W3C.CSS.Color.Property
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Color.Property>> {
            styled(color)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func colorInterpolation(
            _ colorInterpolation: W3C.CSS.ColorInterpolation
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColorInterpolation>> {
            styled(colorInterpolation)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func colorInterpolationFilters(
            _ colorInterpolationFilters: W3C.CSS.ColorInterpolationFilters
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColorInterpolationFilters>> {
            styled(colorInterpolationFilters)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func colorScheme(
            _ colorScheme: W3C.CSS.ColorScheme
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColorScheme>> {
            styled(colorScheme)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnCount(
            _ columnCount: W3C.CSS.ColumnCount
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnCount>> {
            styled(columnCount)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnFill(
            _ columnFill: W3C.CSS.ColumnFill
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnFill>> {
            styled(columnFill)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnGap(
            _ columnGap: W3C.CSS.ColumnGap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnGap>> {
            styled(columnGap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnRule(
            _ columnRule: W3C.CSS.ColumnRule
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnRule>> {
            styled(columnRule)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnRuleColor(
            _ columnRuleColor: W3C.CSS.ColumnRuleColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnRuleColor>> {
            styled(columnRuleColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnRuleStyle(
            _ columnRuleStyle: W3C.CSS.ColumnRuleStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnRuleStyle>> {
            styled(columnRuleStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnRuleWidth(
            _ columnRuleWidth: W3C.CSS.ColumnRuleWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnRuleWidth>> {
            styled(columnRuleWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnSpan(
            _ columnSpan: W3C.CSS.ColumnSpan
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnSpan>> {
            styled(columnSpan)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columnWidth(
            _ columnWidth: W3C.CSS.ColumnWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnWidth>> {
            styled(columnWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func columns(
            _ columns: W3C.CSS.Columns
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Columns>> {
            styled(columns)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func contain(
            _ contain: W3C.CSS.Contain
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Contain>> {
            styled(contain)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containIntrinsicBlockSize(
            _ containIntrinsicBlockSize: W3C.CSS.ContainIntrinsicBlockSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainIntrinsicBlockSize>> {
            styled(containIntrinsicBlockSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containIntrinsicHeight(
            _ containIntrinsicHeight: W3C.CSS.ContainIntrinsicHeight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainIntrinsicHeight>> {
            styled(containIntrinsicHeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containIntrinsicInlineSize(
            _ containIntrinsicInlineSize: W3C.CSS.ContainIntrinsicInlineSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainIntrinsicInlineSize>> {
            styled(containIntrinsicInlineSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containIntrinsicSize(
            _ containIntrinsicSize: W3C.CSS.ContainIntrinsicSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainIntrinsicSize>> {
            styled(containIntrinsicSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containIntrinsicWidth(
            _ containIntrinsicWidth: W3C.CSS.ContainIntrinsicWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainIntrinsicWidth>> {
            styled(containIntrinsicWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containerName(
            _ containerName: W3C.CSS.ContainerName
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainerName>> {
            styled(containerName)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func containerType(
            _ containerType: W3C.CSS.ContainerType
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContainerType>> {
            styled(containerType)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func content(
            _ content: W3C.CSS.Content
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Content>> {
            styled(content)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func contentVisibility(
            _ contentVisibility: W3C.CSS.ContentVisibility
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ContentVisibility>> {
            styled(contentVisibility)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func counterIncrement(
            _ counterIncrement: W3C.CSS.CounterIncrement
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CounterIncrement>> {
            styled(counterIncrement)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func counterReset(
            _ counterReset: W3C.CSS.CounterReset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CounterReset>> {
            styled(counterReset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func counterSet(
            _ counterSet: W3C.CSS.CounterSet
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CounterSet>> {
            styled(counterSet)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func cursor(
            _ cursor: W3C.CSS.Cursor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Cursor>> {
            styled(cursor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func cx(
            _ cx: W3C.CSS.Cx
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Cx>> {
            styled(cx)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func cy(
            _ cy: W3C.CSS.Cy
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Cy>> {
            styled(cy)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func d(
            _ d: W3C.CSS.D
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.D>> {
            styled(d)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func direction(
            _ direction: W3C.CSS.Direction
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Direction>> {
            styled(direction)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func display(
            _ display: W3C.CSS.Display
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Display>> {
            styled(display)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func dominantBaseline(
            _ dominantBaseline: W3C.CSS.DominantBaseline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.DominantBaseline>> {
            styled(dominantBaseline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func emptyCells(
            _ emptyCells: W3C.CSS.EmptyCells
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.EmptyCells>> {
            styled(emptyCells)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fieldSizing(
            _ fieldSizing: W3C.CSS.FieldSizing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FieldSizing>> {
            styled(fieldSizing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fill(
            _ fill: W3C.CSS.Fill
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Fill>> {
            styled(fill)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fillOpacity(
            _ fillOpacity: W3C.CSS.FillOpacity
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FillOpacity>> {
            styled(fillOpacity)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fillRule(
            _ fillRule: W3C.CSS.FillRule
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FillRule>> {
            styled(fillRule)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func filter(
            _ filter: W3C.CSS.Filter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Filter>> {
            styled(filter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flex(
            _ flex: W3C.CSS.Flex.Property
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Flex.Property>> {
            styled(flex)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flexBasis(
            _ flexBasis: W3C.CSS.FlexBasis
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FlexBasis>> {
            styled(flexBasis)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flexDirection(
            _ flexDirection: W3C.CSS.FlexDirection
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FlexDirection>> {
            styled(flexDirection)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flexFlow(
            _ flexFlow: W3C.CSS.FlexFlow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FlexFlow>> {
            styled(flexFlow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flexGrow(
            _ flexGrow: W3C.CSS.FlexGrow = 1
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FlexGrow>> {
            styled(flexGrow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flexShrink(
            _ flexShrink: W3C.CSS.FlexShrink = 1
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FlexShrink>> {
            styled(flexShrink)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func flexWrap(
            _ flexWrap: W3C.CSS.FlexWrap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FlexWrap>> {
            styled(flexWrap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func float(
            _ float: W3C.CSS.Float
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Float>> {
            styled(float)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func floodColor(
            _ floodColor: W3C.CSS.FloodColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FloodColor>> {
            styled(floodColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func floodOpacity(
            _ floodOpacity: W3C.CSS.FloodOpacity
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FloodOpacity>> {
            styled(floodOpacity)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func font(
            _ font: W3C.CSS.Font
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Font>> {
            styled(font)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontFamily(
            _ fontFamily: W3C.CSS.FontFamily
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontFamily>> {
            styled(fontFamily)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontFeatureSettings(
            _ fontFeatureSettings: W3C.CSS.FontFeatureSettings
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontFeatureSettings>> {
            styled(fontFeatureSettings)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontKerning(
            _ fontKerning: W3C.CSS.FontKerning
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontKerning>> {
            styled(fontKerning)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontLanguageOverride(
            _ fontLanguageOverride: W3C.CSS.FontLanguageOverride
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontLanguageOverride>> {
            styled(fontLanguageOverride)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontOpticalSizing(
            _ fontOpticalSizing: W3C.CSS.FontOpticalSizing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontOpticalSizing>> {
            styled(fontOpticalSizing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontPalette(
            _ fontPalette: W3C.CSS.FontPalette
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontPalette>> {
            styled(fontPalette)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSize(
            _ fontSize: W3C.CSS.FontSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSize>> {
            styled(fontSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSizeAdjust(
            _ fontSizeAdjust: W3C.CSS.FontSizeAdjust
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSizeAdjust>> {
            styled(fontSizeAdjust)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSmooth(
            _ fontSmooth: W3C.CSS.FontSmooth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSmooth>> {
            styled(fontSmooth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontStretch(
            _ fontStretch: W3C.CSS.FontStretch
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontStretch>> {
            styled(fontStretch)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontStyle(
            _ fontStyle: W3C.CSS.FontStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontStyle>> {
            styled(fontStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSynthesis(
            _ fontSynthesis: W3C.CSS.FontSynthesis
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSynthesis>> {
            styled(fontSynthesis)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSynthesisPosition(
            _ fontSynthesisPosition: W3C.CSS.FontSynthesisPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSynthesisPosition>> {
            styled(fontSynthesisPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSynthesisSmallCaps(
            _ fontSynthesisSmallCaps: W3C.CSS.FontSynthesisSmallCaps
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSynthesisSmallCaps>> {
            styled(fontSynthesisSmallCaps)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSynthesisStyle(
            _ fontSynthesisStyle: W3C.CSS.FontSynthesisStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSynthesisStyle>> {
            styled(fontSynthesisStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontSynthesisWeight(
            _ fontSynthesisWeight: W3C.CSS.FontSynthesisWeight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontSynthesisWeight>> {
            styled(fontSynthesisWeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariant(
            _ fontVariant: W3C.CSS.FontVariant
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariant>> {
            styled(fontVariant)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantAlternates(
            _ fontVariantAlternates: W3C.CSS.FontVariantAlternates
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantAlternates>> {
            styled(fontVariantAlternates)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantCaps(
            _ fontVariantCaps: W3C.CSS.FontVariantCaps
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantCaps>> {
            styled(fontVariantCaps)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantEastAsian(
            _ fontVariantEastAsian: W3C.CSS.FontVariantEastAsian
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantEastAsian>> {
            styled(fontVariantEastAsian)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantEmoji(
            _ fontVariantEmoji: W3C.CSS.FontVariantEmoji
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantEmoji>> {
            styled(fontVariantEmoji)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantLigatures(
            _ fontVariantLigatures: W3C.CSS.FontVariantLigatures
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantLigatures>> {
            styled(fontVariantLigatures)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantNumeric(
            _ fontVariantNumeric: W3C.CSS.FontVariantNumeric
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantNumeric>> {
            styled(fontVariantNumeric)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariantPosition(
            _ fontVariantPosition: W3C.CSS.FontVariantPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariantPosition>> {
            styled(fontVariantPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontVariationSettings(
            _ fontVariationSettings: W3C.CSS.FontVariationSettings
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontVariationSettings>> {
            styled(fontVariationSettings)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func fontWeight(
            _ fontWeight: W3C.CSS.FontWeight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FontWeight>> {
            styled(fontWeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func forcedColorAdjust(
            _ forcedColorAdjust: W3C.CSS.ForcedColorAdjust
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ForcedColorAdjust>> {
            styled(forcedColorAdjust)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gap(
            _ gap: W3C.CSS.Gap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Gap>> {
            styled(gap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func grid(
            _ grid: W3C.CSS.Grid
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Grid>> {
            styled(grid)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridArea(
            _ gridArea: W3C.CSS.GridArea
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridArea>> {
            styled(gridArea)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridAutoColumns(
            _ gridAutoColumns: W3C.CSS.GridAutoColumns
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridAutoColumns>> {
            styled(gridAutoColumns)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridAutoFlow(
            _ gridAutoFlow: W3C.CSS.GridAutoFlow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridAutoFlow>> {
            styled(gridAutoFlow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridAutoRows(
            _ gridAutoRows: W3C.CSS.GridAutoRows
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridAutoRows>> {
            styled(gridAutoRows)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridColumn(
            _ gridColumn: W3C.CSS.GridColumn
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridColumn>> {
            styled(gridColumn)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridColumnEnd(
            _ gridColumnEnd: W3C.CSS.GridColumnEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridColumnEnd>> {
            styled(gridColumnEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridColumnStart(
            _ gridColumnStart: W3C.CSS.GridColumnStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridColumnStart>> {
            styled(gridColumnStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridRow(
            _ gridRow: W3C.CSS.GridRow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridRow>> {
            styled(gridRow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridRowEnd(
            _ gridRowEnd: W3C.CSS.GridRowEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridRowEnd>> {
            styled(gridRowEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridRowStart(
            _ gridRowStart: W3C.CSS.GridRowStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridRowStart>> {
            styled(gridRowStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridTemplate(
            _ gridTemplate: W3C.CSS.GridTemplate
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridTemplate>> {
            styled(gridTemplate)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridTemplateAreas(
            _ gridTemplateAreas: W3C.CSS.GridTemplateAreas
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridTemplateAreas>> {
            styled(gridTemplateAreas)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridTemplateColumns(
            _ gridTemplateColumns: W3C.CSS.GridTemplateColumns
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridTemplateColumns>> {
            styled(gridTemplateColumns)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func gridTemplateRows(
            _ gridTemplateRows: W3C.CSS.GridTemplateRows
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.GridTemplateRows>> {
            styled(gridTemplateRows)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func hangingPunctuation(
            _ hangingPunctuation: W3C.CSS.HangingPunctuation
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.HangingPunctuation>> {
            styled(hangingPunctuation)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func height(
            _ height: W3C.CSS.Height
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Height>> {
            styled(height)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func hyphenateCharacter(
            _ hyphenateCharacter: W3C.CSS.HyphenateCharacter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.HyphenateCharacter>> {
            styled(hyphenateCharacter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func hyphenateLimitChars(
            _ hyphenateLimitChars: W3C.CSS.HyphenateLimitChars
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.HyphenateLimitChars>> {
            styled(hyphenateLimitChars)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func hyphens(
            _ hyphens: W3C.CSS.Hyphens
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Hyphens>> {
            styled(hyphens)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func imageOrientation(
            _ imageOrientation: W3C.CSS.ImageOrientation
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ImageOrientation>> {
            styled(imageOrientation)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func imageRendering(
            _ imageRendering: W3C.CSS.ImageRendering
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ImageRendering>> {
            styled(imageRendering)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func imageResolution(
            _ imageResolution: W3C.CSS.ImageResolution
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ImageResolution>> {
            styled(imageResolution)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func imeMode(
            _ imeMode: W3C.CSS.ImeMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ImeMode>> {
            styled(imeMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func initialLetter(
            _ initialLetter: W3C.CSS.InitialLetter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InitialLetter>> {
            styled(initialLetter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func inlineSize(
            _ inlineSize: W3C.CSS.InlineSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InlineSize>> {
            styled(inlineSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func inset(
            _ inset: W3C.CSS.Inset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Inset>> {
            styled(inset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func insetBlock(
            _ insetBlock: W3C.CSS.InsetBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InsetBlock>> {
            styled(insetBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func insetBlockEnd(
            _ insetBlockEnd: W3C.CSS.InsetBlockEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InsetBlockEnd>> {
            styled(insetBlockEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func insetBlockStart(
            _ insetBlockStart: W3C.CSS.InsetBlockStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InsetBlockStart>> {
            styled(insetBlockStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func insetInline(
            _ insetInline: W3C.CSS.InsetInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InsetInline>> {
            styled(insetInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func insetInlineEnd(
            _ insetInlineEnd: W3C.CSS.InsetInlineEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InsetInlineEnd>> {
            styled(insetInlineEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func insetInlineStart(
            _ insetInlineStart: W3C.CSS.InsetInlineStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InsetInlineStart>> {
            styled(insetInlineStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func interpolateSize(
            _ interpolateSize: W3C.CSS.InterpolateSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.InterpolateSize>> {
            styled(interpolateSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func isolation(
            _ isolation: W3C.CSS.Compositing.Isolation
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Compositing.Isolation>> {
            styled(isolation)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func justifyContent(
            _ justifyContent: W3C.CSS.JustifyContent
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.JustifyContent>> {
            styled(justifyContent)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func justifyItems(
            _ justifyItems: W3C.CSS.JustifyItems
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.JustifyItems>> {
            styled(justifyItems)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func justifySelf(
            _ justifySelf: W3C.CSS.JustifySelf
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.JustifySelf>> {
            styled(justifySelf)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func left(
            _ left: W3C.CSS.Left
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Left>> {
            styled(left)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func letterSpacing(
            _ letterSpacing: W3C.CSS.LetterSpacing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LetterSpacing>> {
            styled(letterSpacing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func letterSpacingEastAsian(
            _ letterSpacingEastAsian: W3C.CSS.LetterSpacingEastAsian
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LetterSpacingEastAsian>> {
            styled(letterSpacingEastAsian)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func lightingColor(
            _ lightingColor: W3C.CSS.LightingColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LightingColor>> {
            styled(lightingColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func lineBreak(
            _ lineBreak: W3C.CSS.LineBreak
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LineBreak>> {
            styled(lineBreak)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func lineClamp(
            _ lineClamp: W3C.CSS.LineClamp
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LineClamp>> {
            styled(lineClamp)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func lineHeight(
            _ lineHeight: W3C.CSS.LineHeight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LineHeight>> {
            styled(lineHeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func lineHeightStep(
            _ lineHeightStep: W3C.CSS.LineHeightStep
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LineHeightStep>> {
            styled(lineHeightStep)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func listStyle(
            _ listStyle: W3C.CSS.ListStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ListStyle>> {
            styled(listStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func listStyleImage(
            _ listStyleImage: W3C.CSS.ListStyleImage
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ListStyleImage>> {
            styled(listStyleImage)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func listStylePosition(
            _ listStylePosition: W3C.CSS.ListStylePosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ListStylePosition>> {
            styled(listStylePosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func listStyleType(
            _ listStyleType: W3C.CSS.ListStyleType
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ListStyleType>> {
            styled(listStyleType)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func margin(
            _ margin: W3C.CSS.Margin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Margin>> {
            styled(margin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginBlock(
            _ marginBlock: W3C.CSS.MarginBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginBlock>> {
            styled(marginBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginBlockEnd(
            _ marginBlockEnd: W3C.CSS.MarginBlockEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginBlockEnd>> {
            styled(marginBlockEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginBlockStart(
            _ marginBlockStart: W3C.CSS.MarginBlockStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginBlockStart>> {
            styled(marginBlockStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginBottom(
            _ marginBottom: W3C.CSS.MarginBottom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginBottom>> {
            styled(marginBottom)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginInline(
            _ marginInline: W3C.CSS.MarginInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginInline>> {
            styled(marginInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginInlineEnd(
            _ marginInlineEnd: W3C.CSS.MarginInlineEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginInlineEnd>> {
            styled(marginInlineEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginInlineStart(
            _ marginInlineStart: W3C.CSS.MarginInlineStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginInlineStart>> {
            styled(marginInlineStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginLeft(
            _ marginLeft: W3C.CSS.MarginLeft
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginLeft>> {
            styled(marginLeft)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginRight(
            _ marginRight: W3C.CSS.MarginRight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginRight>> {
            styled(marginRight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginTop(
            _ marginTop: W3C.CSS.MarginTop
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginTop>> {
            styled(marginTop)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marginTrim(
            _ marginTrim: W3C.CSS.MarginTrim
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarginTrim>> {
            styled(marginTrim)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func marker(
            _ marker: W3C.CSS.Marker
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Marker>> {
            styled(marker)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func markerEnd(
            _ markerEnd: W3C.CSS.MarkerEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarkerEnd>> {
            styled(markerEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func markerMid(
            _ markerMid: W3C.CSS.MarkerMid
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarkerMid>> {
            styled(markerMid)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func markerStart(
            _ markerStart: W3C.CSS.MarkerStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MarkerStart>> {
            styled(markerStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mask(
            _ mask: W3C.CSS.Mask
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Mask>> {
            styled(mask)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorder(
            _ maskBorder: W3C.CSS.MaskBorder
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorder>> {
            styled(maskBorder)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorderMode(
            _ maskBorderMode: W3C.CSS.MaskBorderMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorderMode>> {
            styled(maskBorderMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorderOutset(
            _ maskBorderOutset: W3C.CSS.MaskBorderOutset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorderOutset>> {
            styled(maskBorderOutset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorderRepeat(
            _ maskBorderRepeat: W3C.CSS.MaskBorderRepeat
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorderRepeat>> {
            styled(maskBorderRepeat)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorderSlice(
            _ maskBorderSlice: W3C.CSS.MaskBorderSlice
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorderSlice>> {
            styled(maskBorderSlice)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorderSource(
            _ maskBorderSource: W3C.CSS.MaskBorderSource
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorderSource>> {
            styled(maskBorderSource)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskBorderWidth(
            _ maskBorderWidth: W3C.CSS.MaskBorderWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskBorderWidth>> {
            styled(maskBorderWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskClip(
            _ maskClip: W3C.CSS.MaskClip
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskClip>> {
            styled(maskClip)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskComposite(
            _ maskComposite: W3C.CSS.MaskComposite
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskComposite>> {
            styled(maskComposite)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskImage(
            _ maskImage: W3C.CSS.MaskImage
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskImage>> {
            styled(maskImage)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskMode(
            _ maskMode: W3C.CSS.MaskMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskMode>> {
            styled(maskMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskOrigin(
            _ maskOrigin: W3C.CSS.MaskOrigin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskOrigin>> {
            styled(maskOrigin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskPosition(
            _ maskPosition: W3C.CSS.MaskPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskPosition>> {
            styled(maskPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskRepeat(
            _ maskRepeat: W3C.CSS.MaskRepeat
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskRepeat>> {
            styled(maskRepeat)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskSize(
            _ maskSize: W3C.CSS.MaskSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskSize>> {
            styled(maskSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maskType(
            _ maskType: W3C.CSS.MaskType
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaskType>> {
            styled(maskType)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mathDepth(
            _ mathDepth: W3C.CSS.MathDepth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MathDepth>> {
            styled(mathDepth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mathShift(
            _ mathShift: W3C.CSS.MathShift
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MathShift>> {
            styled(mathShift)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mathStyle(
            _ mathStyle: W3C.CSS.MathStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MathStyle>> {
            styled(mathStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maxBlockSize(
            _ maxBlockSize: W3C.CSS.MaxBlockSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaxBlockSize>> {
            styled(maxBlockSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maxHeight(
            _ maxHeight: W3C.CSS.MaxHeight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaxHeight>> {
            styled(maxHeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maxInlineSize(
            _ maxInlineSize: W3C.CSS.MaxInlineSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaxInlineSize>> {
            styled(maxInlineSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func maxWidth(
            _ maxWidth: W3C.CSS.MaxWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MaxWidth>> {
            styled(maxWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func minBlockSize(
            _ minBlockSize: W3C.CSS.MinBlockSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MinBlockSize>> {
            styled(minBlockSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func minHeight(
            _ minHeight: W3C.CSS.MinHeight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MinHeight>> {
            styled(minHeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func minInlineSize(
            _ minInlineSize: W3C.CSS.MinInlineSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MinInlineSize>> {
            styled(minInlineSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func minWidth(
            _ minWidth: W3C.CSS.MinWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MinWidth>> {
            styled(minWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mixBlendMode(
            _ mixBlendMode: W3C.CSS.Compositing.MixBlendMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Compositing.MixBlendMode>> {
            styled(mixBlendMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mozFloatEdge(
            _ mozFloatEdge: W3C.CSS.MozFloatEdge
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MozFloatEdge>> {
            styled(mozFloatEdge)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mozForceBrokenImageIcon(
            _ mozForceBrokenImageIcon: W3C.CSS.MozForceBrokenImageIcon
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MozForceBrokenImageIcon>> {
            styled(mozForceBrokenImageIcon)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mozImageRegion(
            _ mozImageRegion: W3C.CSS.MozImageRegion
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MozImageRegion>> {
            styled(mozImageRegion)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mozOrient(
            _ mozOrient: W3C.CSS.MozOrient
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MozOrient>> {
            styled(mozOrient)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mozUserFocus(
            _ mozUserFocus: W3C.CSS.MozUserFocus
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MozUserFocus>> {
            styled(mozUserFocus)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func mozUserInput(
            _ mozUserInput: W3C.CSS.MozUserInput
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.MozUserInput>> {
            styled(mozUserInput)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func objectFit(
            _ objectFit: W3C.CSS.ObjectFit
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ObjectFit>> {
            styled(objectFit)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func objectPosition(
            _ objectPosition: W3C.CSS.ObjectPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ObjectPosition>> {
            styled(objectPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func offset(
            _ offset: W3C.CSS.Offset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Offset>> {
            styled(offset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func offsetAnchor(
            _ offsetAnchor: W3C.CSS.OffsetAnchor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OffsetAnchor>> {
            styled(offsetAnchor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func offsetDistance(
            _ offsetDistance: W3C.CSS.OffsetDistance
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OffsetDistance>> {
            styled(offsetDistance)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func offsetPath(
            _ offsetPath: W3C.CSS.OffsetPath
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OffsetPath>> {
            styled(offsetPath)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func offsetPosition(
            _ offsetPosition: W3C.CSS.OffsetPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OffsetPosition>> {
            styled(offsetPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func offsetRotate(
            _ offsetRotate: W3C.CSS.OffsetRotate
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OffsetRotate>> {
            styled(offsetRotate)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func opacity(
            _ opacity: W3C.CSS.Opacity
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Opacity>> {
            styled(opacity)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func order(
            _ order: W3C.CSS.Order
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Order>> {
            styled(order)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func orphans(
            _ orphans: W3C.CSS.Orphans
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Orphans>> {
            styled(orphans)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func outline(
            _ outline: W3C.CSS.Outline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Outline>> {
            styled(outline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func outlineColor(
            _ outlineColor: W3C.CSS.OutlineColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OutlineColor>> {
            styled(outlineColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func outlineOffset(
            _ outlineOffset: W3C.CSS.OutlineOffset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OutlineOffset>> {
            styled(outlineOffset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func outlineStyle(
            _ outlineStyle: W3C.CSS.OutlineStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OutlineStyle>> {
            styled(outlineStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func outlineWidth(
            _ outlineWidth: W3C.CSS.OutlineWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OutlineWidth>> {
            styled(outlineWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflow(
            _ overflow: W3C.CSS.Overflow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Overflow>> {
            styled(overflow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowAnchor(
            _ overflowAnchor: W3C.CSS.OverflowAnchor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowAnchor>> {
            styled(overflowAnchor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowBlock(
            _ overflowBlock: W3C.CSS.OverflowBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowBlock>> {
            styled(overflowBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowClipMargin(
            _ overflowClipMargin: W3C.CSS.OverflowClipMargin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowClipMargin>> {
            styled(overflowClipMargin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowInline(
            _ overflowInline: W3C.CSS.OverflowInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowInline>> {
            styled(overflowInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowWrap(
            _ overflowWrap: W3C.CSS.OverflowWrap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowWrap>> {
            styled(overflowWrap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowX(
            _ overflowX: W3C.CSS.OverflowX
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowX>> {
            styled(overflowX)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overflowY(
            _ overflowY: W3C.CSS.OverflowY
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverflowY>> {
            styled(overflowY)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overlay(
            _ overlay: W3C.CSS.Overlay
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Overlay>> {
            styled(overlay)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overscrollBehavior(
            _ overscrollBehavior: W3C.CSS.OverscrollBehavior
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverscrollBehavior>> {
            styled(overscrollBehavior)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overscrollBehaviorBlock(
            _ overscrollBehaviorBlock: W3C.CSS.OverscrollBehaviorBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverscrollBehaviorBlock>> {
            styled(overscrollBehaviorBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overscrollBehaviorInline(
            _ overscrollBehaviorInline: W3C.CSS.OverscrollBehaviorInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverscrollBehaviorInline>> {
            styled(overscrollBehaviorInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overscrollBehaviorX(
            _ overscrollBehaviorX: W3C.CSS.OverscrollBehaviorX
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverscrollBehaviorX>> {
            styled(overscrollBehaviorX)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func overscrollBehaviorY(
            _ overscrollBehaviorY: W3C.CSS.OverscrollBehaviorY
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OverscrollBehaviorY>> {
            styled(overscrollBehaviorY)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func padding(
            _ padding: W3C.CSS.Padding
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Padding>> {
            styled(padding)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingBlock(
            _ paddingBlock: W3C.CSS.PaddingBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingBlock>> {
            styled(paddingBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingBlockEnd(
            _ paddingBlockEnd: W3C.CSS.PaddingBlockEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingBlockEnd>> {
            styled(paddingBlockEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingBlockStart(
            _ paddingBlockStart: W3C.CSS.PaddingBlockStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingBlockStart>> {
            styled(paddingBlockStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingBottom(
            _ paddingBottom: W3C.CSS.PaddingBottom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingBottom>> {
            styled(paddingBottom)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingInline(
            _ paddingInline: W3C.CSS.PaddingInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingInline>> {
            styled(paddingInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingInlineEnd(
            _ paddingInlineEnd: W3C.CSS.PaddingInlineEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingInlineEnd>> {
            styled(paddingInlineEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingInlineStart(
            _ paddingInlineStart: W3C.CSS.PaddingInlineStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingInlineStart>> {
            styled(paddingInlineStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingLeft(
            _ paddingLeft: W3C.CSS.PaddingLeft
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingLeft>> {
            styled(paddingLeft)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingRight(
            _ paddingRight: W3C.CSS.PaddingRight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingRight>> {
            styled(paddingRight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paddingTop(
            _ paddingTop: W3C.CSS.PaddingTop
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaddingTop>> {
            styled(paddingTop)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func pageBreakAfter(
            _ pageBreakAfter: W3C.CSS.PageBreakAfter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PageBreakAfter>> {
            styled(pageBreakAfter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func pageBreakBefore(
            _ pageBreakBefore: W3C.CSS.PageBreakBefore
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PageBreakBefore>> {
            styled(pageBreakBefore)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func pageBreakInside(
            _ pageBreakInside: W3C.CSS.PageBreakInside
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PageBreakInside>> {
            styled(pageBreakInside)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func paintOrder(
            _ paintOrder: W3C.CSS.PaintOrder
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PaintOrder>> {
            styled(paintOrder)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func perspective(
            _ perspective: W3C.CSS.Perspective
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Perspective>> {
            styled(perspective)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func perspectiveOrigin(
            _ perspectiveOrigin: W3C.CSS.PerspectiveOrigin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PerspectiveOrigin>> {
            styled(perspectiveOrigin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func placeContent(
            _ placeContent: W3C.CSS.PlaceContent
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PlaceContent>> {
            styled(placeContent)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func placeItems(
            _ placeItems: W3C.CSS.PlaceItems
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PlaceItems>> {
            styled(placeItems)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func placeSelf(
            _ placeSelf: W3C.CSS.PlaceSelf
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PlaceSelf>> {
            styled(placeSelf)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func pointerEvents(
            _ pointerEvents: W3C.CSS.PointerEvents
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PointerEvents>> {
            styled(pointerEvents)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func position(
            _ position: W3C.CSS.Position.Property
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Position.Property>> {
            styled(position)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func positionAnchor(
            _ positionAnchor: W3C.CSS.PositionAnchor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PositionAnchor>> {
            styled(positionAnchor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func positionArea(
            _ positionArea: W3C.CSS.PositionArea
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PositionArea>> {
            styled(positionArea)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func positionTryFallbacks(
            _ positionTryFallbacks: W3C.CSS.PositionTryFallbacks
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PositionTryFallbacks>> {
            styled(positionTryFallbacks)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func positionTryOrder(
            _ positionTryOrder: W3C.CSS.PositionTryOrder
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PositionTryOrder>> {
            styled(positionTryOrder)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func positionVisibility(
            _ positionVisibility: W3C.CSS.PositionVisibility
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PositionVisibility>> {
            styled(positionVisibility)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func printColorAdjust(
            _ printColorAdjust: W3C.CSS.PrintColorAdjust
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PrintColorAdjust>> {
            styled(printColorAdjust)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func punctuationWrap(
            _ punctuationWrap: W3C.CSS.PunctuationWrap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.PunctuationWrap>> {
            styled(punctuationWrap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func quotes(
            _ quotes: W3C.CSS.Quotes
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Quotes>> {
            styled(quotes)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func r(
            _ r: W3C.CSS.R
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.R>> {
            styled(r)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func resize(
            _ resize: W3C.CSS.Resize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Resize>> {
            styled(resize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func right(
            _ right: W3C.CSS.Right
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Right>> {
            styled(right)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func rotate(
            _ rotate: W3C.CSS.Rotate
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Rotate>> {
            styled(rotate)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func rowGap(
            _ rowGap: W3C.CSS.RowGap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.RowGap>> {
            styled(rowGap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func rubyAlign(
            _ rubyAlign: W3C.CSS.RubyAlign
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.RubyAlign>> {
            styled(rubyAlign)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func rubyPosition(
            _ rubyPosition: W3C.CSS.RubyPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.RubyPosition>> {
            styled(rubyPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func rx(
            _ rx: W3C.CSS.Rx
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Rx>> {
            styled(rx)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func ry(
            _ ry: W3C.CSS.Ry
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Ry>> {
            styled(ry)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scale(
            _ scale: W3C.CSS.Scale
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Scale>> {
            styled(scale)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollBehavior(
            _ scrollBehavior: W3C.CSS.ScrollBehavior
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollBehavior>> {
            styled(scrollBehavior)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMargin(
            _ scrollMargin: W3C.CSS.ScrollMargin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMargin>> {
            styled(scrollMargin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginBlock(
            _ scrollMarginBlock: W3C.CSS.ScrollMarginBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginBlock>> {
            styled(scrollMarginBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginBlockEnd(
            _ scrollMarginBlockEnd: W3C.CSS.ScrollMarginBlockEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginBlockEnd>> {
            styled(scrollMarginBlockEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginBlockStart(
            _ scrollMarginBlockStart: W3C.CSS.ScrollMarginBlockStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginBlockStart>> {
            styled(scrollMarginBlockStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginBottom(
            _ scrollMarginBottom: W3C.CSS.ScrollMarginBottom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginBottom>> {
            styled(scrollMarginBottom)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginInline(
            _ scrollMarginInline: W3C.CSS.ScrollMarginInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginInline>> {
            styled(scrollMarginInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginInlineEnd(
            _ scrollMarginInlineEnd: W3C.CSS.ScrollMarginInlineEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginInlineEnd>> {
            styled(scrollMarginInlineEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginInlineStart(
            _ scrollMarginInlineStart: W3C.CSS.ScrollMarginInlineStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginInlineStart>> {
            styled(scrollMarginInlineStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginLeft(
            _ scrollMarginLeft: W3C.CSS.ScrollMarginLeft
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginLeft>> {
            styled(scrollMarginLeft)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginRight(
            _ scrollMarginRight: W3C.CSS.ScrollMarginRight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginRight>> {
            styled(scrollMarginRight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollMarginTop(
            _ scrollMarginTop: W3C.CSS.ScrollMarginTop
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollMarginTop>> {
            styled(scrollMarginTop)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPadding(
            _ scrollPadding: W3C.CSS.ScrollPadding
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPadding>> {
            styled(scrollPadding)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingBlock(
            _ scrollPaddingBlock: W3C.CSS.ScrollPaddingBlock
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingBlock>> {
            styled(scrollPaddingBlock)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingBlockEnd(
            _ scrollPaddingBlockEnd: W3C.CSS.ScrollPaddingBlockEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingBlockEnd>> {
            styled(scrollPaddingBlockEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingBlockStart(
            _ scrollPaddingBlockStart: W3C.CSS.ScrollPaddingBlockStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingBlockStart>> {
            styled(scrollPaddingBlockStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingBottom(
            _ scrollPaddingBottom: W3C.CSS.ScrollPaddingBottom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingBottom>> {
            styled(scrollPaddingBottom)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingInline(
            _ scrollPaddingInline: W3C.CSS.ScrollPaddingInline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingInline>> {
            styled(scrollPaddingInline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingInlineEnd(
            _ scrollPaddingInlineEnd: W3C.CSS.ScrollPaddingInlineEnd
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingInlineEnd>> {
            styled(scrollPaddingInlineEnd)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingInlineStart(
            _ scrollPaddingInlineStart: W3C.CSS.ScrollPaddingInlineStart
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingInlineStart>> {
            styled(scrollPaddingInlineStart)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingLeft(
            _ scrollPaddingLeft: W3C.CSS.ScrollPaddingLeft
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingLeft>> {
            styled(scrollPaddingLeft)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingRight(
            _ scrollPaddingRight: W3C.CSS.ScrollPaddingRight
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingRight>> {
            styled(scrollPaddingRight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollPaddingTop(
            _ scrollPaddingTop: W3C.CSS.ScrollPaddingTop
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollPaddingTop>> {
            styled(scrollPaddingTop)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollSnapAlign(
            _ scrollSnapAlign: W3C.CSS.ScrollSnapAlign
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollSnapAlign>> {
            styled(scrollSnapAlign)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollSnapStop(
            _ scrollSnapStop: W3C.CSS.ScrollSnapStop
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollSnapStop>> {
            styled(scrollSnapStop)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollSnapType(
            _ scrollSnapType: W3C.CSS.ScrollSnapType
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollSnapType>> {
            styled(scrollSnapType)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollTimeline(
            _ scrollTimeline: W3C.CSS.ScrollTimeline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollTimeline>> {
            styled(scrollTimeline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollTimelineAxis(
            _ scrollTimelineAxis: W3C.CSS.ScrollTimelineAxis
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollTimelineAxis>> {
            styled(scrollTimelineAxis)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollTimelineName(
            _ scrollTimelineName: W3C.CSS.ScrollTimelineName
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollTimelineName>> {
            styled(scrollTimelineName)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollbarColor(
            _ scrollbarColor: W3C.CSS.ScrollbarColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollbarColor>> {
            styled(scrollbarColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollbarGutter(
            _ scrollbarGutter: W3C.CSS.ScrollbarGutter
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollbarGutter>> {
            styled(scrollbarGutter)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func scrollbarWidth(
            _ scrollbarWidth: W3C.CSS.ScrollbarWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ScrollbarWidth>> {
            styled(scrollbarWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func shapeImageThreshold(
            _ shapeImageThreshold: W3C.CSS.ShapeImageThreshold
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ShapeImageThreshold>> {
            styled(shapeImageThreshold)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func shapeMargin(
            _ shapeMargin: W3C.CSS.ShapeMargin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ShapeMargin>> {
            styled(shapeMargin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func shapeOutside(
            _ shapeOutside: W3C.CSS.ShapeOutside
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ShapeOutside>> {
            styled(shapeOutside)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func shapeRendering(
            _ shapeRendering: W3C.CSS.ShapeRendering
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ShapeRendering>> {
            styled(shapeRendering)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func size(
            _ size: W3C.CSS.Size
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Size>> {
            styled(size)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func speakAs(
            _ speakAs: W3C.CSS.SpeakAs
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.SpeakAs>> {
            styled(speakAs)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func stopColor(
            _ stopColor: W3C.CSS.StopColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StopColor>> {
            styled(stopColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func stopOpacity(
            _ stopOpacity: W3C.CSS.StopOpacity
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StopOpacity>> {
            styled(stopOpacity)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func stroke(
            _ stroke: W3C.CSS.Stroke
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Stroke>> {
            styled(stroke)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeDasharray(
            _ strokeDasharray: W3C.CSS.StrokeDasharray
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeDasharray>> {
            styled(strokeDasharray)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeDashoffset(
            _ strokeDashoffset: W3C.CSS.StrokeDashoffset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeDashoffset>> {
            styled(strokeDashoffset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeLinecap(
            _ strokeLinecap: W3C.CSS.StrokeLinecap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeLinecap>> {
            styled(strokeLinecap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeLinejoin(
            _ strokeLinejoin: W3C.CSS.StrokeLinejoin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeLinejoin>> {
            styled(strokeLinejoin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeMiterlimit(
            _ strokeMiterlimit: W3C.CSS.StrokeMiterlimit
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeMiterlimit>> {
            styled(strokeMiterlimit)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeOpacity(
            _ strokeOpacity: W3C.CSS.StrokeOpacity
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeOpacity>> {
            styled(strokeOpacity)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func strokeWidth(
            _ strokeWidth: W3C.CSS.StrokeWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StrokeWidth>> {
            styled(strokeWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func tabSize(
            _ tabSize: W3C.CSS.TabSize
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TabSize>> {
            styled(tabSize)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func tableLayout(
            _ tableLayout: W3C.CSS.TableLayout
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TableLayout>> {
            styled(tableLayout)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textAlign(
            _ textAlign: W3C.CSS.TextAlign
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextAlign>> {
            styled(textAlign)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textAlignLast(
            _ textAlignLast: W3C.CSS.TextAlignLast
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextAlignLast>> {
            styled(textAlignLast)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textAnchor(
            _ textAnchor: W3C.CSS.TextAnchor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextAnchor>> {
            styled(textAnchor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textAutospace(
            _ textAutospace: W3C.CSS.TextAutospace
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextAutospace>> {
            styled(textAutospace)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textBox(
            _ textBox: W3C.CSS.TextBox
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextBox>> {
            styled(textBox)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textBoxEdge(
            _ textBoxEdge: W3C.CSS.TextBoxEdge
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextBoxEdge>> {
            styled(textBoxEdge)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textBoxTrim(
            _ textBoxTrim: W3C.CSS.TextBoxTrim
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextBoxTrim>> {
            styled(textBoxTrim)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textCombineUpright(
            _ textCombineUpright: W3C.CSS.TextCombineUpright
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextCombineUpright>> {
            styled(textCombineUpright)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecoration(
            _ textDecoration: W3C.CSS.TextDecoration
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecoration>> {
            styled(textDecoration)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecorationColor(
            _ textDecorationColor: W3C.CSS.TextDecorationColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationColor>> {
            styled(textDecorationColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecorationLine(
            _ textDecorationLine: W3C.CSS.TextDecorationLine
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationLine>> {
            styled(textDecorationLine)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecorationSkip(
            _ textDecorationSkip: W3C.CSS.TextDecorationSkip
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationSkip>> {
            styled(textDecorationSkip)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecorationSkipInk(
            _ textDecorationSkipInk: W3C.CSS.TextDecorationSkipInk
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationSkipInk>> {
            styled(textDecorationSkipInk)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecorationStyle(
            _ textDecorationStyle: W3C.CSS.TextDecorationStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationStyle>> {
            styled(textDecorationStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textDecorationThickness(
            _ textDecorationThickness: W3C.CSS.TextDecorationThickness
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationThickness>> {
            styled(textDecorationThickness)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textEmphasis(
            _ textEmphasis: W3C.CSS.TextEmphasis
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextEmphasis>> {
            styled(textEmphasis)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textEmphasisColor(
            _ textEmphasisColor: W3C.CSS.TextEmphasisColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextEmphasisColor>> {
            styled(textEmphasisColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textEmphasisPosition(
            _ textEmphasisPosition: W3C.CSS.TextEmphasisPosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextEmphasisPosition>> {
            styled(textEmphasisPosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textEmphasisStyle(
            _ textEmphasisStyle: W3C.CSS.TextEmphasisStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextEmphasisStyle>> {
            styled(textEmphasisStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textIndent(
            _ textIndent: W3C.CSS.TextIndent
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextIndent>> {
            styled(textIndent)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textJustify(
            _ textJustify: W3C.CSS.TextJustify
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextJustify>> {
            styled(textJustify)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textKashidaSpace(
            _ textKashidaSpace: W3C.CSS.TextKashidaSpace
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextKashidaSpace>> {
            styled(textKashidaSpace)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textOrientation(
            _ textOrientation: W3C.CSS.TextOrientation
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextOrientation>> {
            styled(textOrientation)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textOverflow(
            _ textOverflow: W3C.CSS.TextOverflow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextOverflow>> {
            styled(textOverflow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textRendering(
            _ textRendering: W3C.CSS.TextRendering
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextRendering>> {
            styled(textRendering)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textShadow(
            _ textShadow: W3C.CSS.TextShadow
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextShadow>> {
            styled(textShadow)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textSizeAdjust(
            _ textSizeAdjust: W3C.CSS.TextSizeAdjust
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextSizeAdjust>> {
            styled(textSizeAdjust)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textSpacing(
            _ textSpacing: W3C.CSS.TextSpacing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextSpacing>> {
            styled(textSpacing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textSpacingTrim(
            _ textSpacingTrim: W3C.CSS.TextSpacingTrim
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextSpacingTrim>> {
            styled(textSpacingTrim)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textTransform(
            _ textTransform: W3C.CSS.TextTransform
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextTransform>> {
            styled(textTransform)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textUnderlineOffset(
            _ textUnderlineOffset: W3C.CSS.TextUnderlineOffset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextUnderlineOffset>> {
            styled(textUnderlineOffset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textUnderlinePosition(
            _ textUnderlinePosition: W3C.CSS.TextUnderlinePosition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextUnderlinePosition>> {
            styled(textUnderlinePosition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textWrap(
            _ textWrap: W3C.CSS.TextWrap
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextWrap>> {
            styled(textWrap)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textWrapMode(
            _ textWrapMode: W3C.CSS.TextWrapMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextWrapMode>> {
            styled(textWrapMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func textWrapStyle(
            _ textWrapStyle: W3C.CSS.TextWrapStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextWrapStyle>> {
            styled(textWrapStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func timelineScope(
            _ timelineScope: W3C.CSS.TimelineScope
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TimelineScope>> {
            styled(timelineScope)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func top(
            _ top: W3C.CSS.Top
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Top>> {
            styled(top)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func touchAction(
            _ touchAction: W3C.CSS.TouchAction
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TouchAction>> {
            styled(touchAction)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transform(
            _ transform: W3C.CSS.Transform
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Transform>> {
            styled(transform)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transformBox(
            _ transformBox: W3C.CSS.TransformBox
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransformBox>> {
            styled(transformBox)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transformOrigin(
            _ transformOrigin: W3C.CSS.TransformOrigin
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransformOrigin>> {
            styled(transformOrigin)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transformStyle(
            _ transformStyle: W3C.CSS.TransformStyle
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransformStyle>> {
            styled(transformStyle)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transition(
            _ transition: W3C.CSS.Transition
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Transition>> {
            styled(transition)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transitionBehavior(
            _ transitionBehavior: W3C.CSS.TransitionBehavior
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransitionBehavior>> {
            styled(transitionBehavior)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transitionDelay(
            _ transitionDelay: W3C.CSS.TransitionDelay
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransitionDelay>> {
            styled(transitionDelay)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transitionDuration(
            _ transitionDuration: W3C.CSS.TransitionDuration
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransitionDuration>> {
            styled(transitionDuration)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transitionProperty(
            _ transitionProperty: W3C.CSS.TransitionProperty
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransitionProperty>> {
            styled(transitionProperty)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func transitionTimingFunction(
            _ transitionTimingFunction: W3C.CSS.TransitionTimingFunction
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TransitionTimingFunction>> {
            styled(transitionTimingFunction)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func translate(
            _ translate: W3C.CSS.Translate
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Translate>> {
            styled(translate)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func unicodeBidi(
            _ unicodeBidi: W3C.CSS.UnicodeBidi
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.UnicodeBidi>> {
            styled(unicodeBidi)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func userModify(
            _ userModify: W3C.CSS.UserModify
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.UserModify>> {
            styled(userModify)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func userSelect(
            _ userSelect: W3C.CSS.UserSelect
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.UserSelect>> {
            styled(userSelect)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func vectorEffect(
            _ vectorEffect: W3C.CSS.VectorEffect
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.VectorEffect>> {
            styled(vectorEffect)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func verticalAlign(
            _ verticalAlign: W3C.CSS.VerticalAlign
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.VerticalAlign>> {
            styled(verticalAlign)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func viewTimeline(
            _ viewTimeline: W3C.CSS.ViewTimeline
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ViewTimeline>> {
            styled(viewTimeline)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func viewTimelineAxis(
            _ viewTimelineAxis: W3C.CSS.ViewTimelineAxis
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ViewTimelineAxis>> {
            styled(viewTimelineAxis)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func viewTimelineInset(
            _ viewTimelineInset: W3C.CSS.ViewTimelineInset
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ViewTimelineInset>> {
            styled(viewTimelineInset)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func viewTimelineName(
            _ viewTimelineName: W3C.CSS.ViewTimelineName
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ViewTimelineName>> {
            styled(viewTimelineName)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func viewTransitionName(
            _ viewTransitionName: W3C.CSS.ViewTransitionName
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ViewTransitionName>> {
            styled(viewTransitionName)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func visibility(
            _ visibility: W3C.CSS.Visibility
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Visibility>> {
            styled(visibility)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitBorderBefore(
            _ webkitBorderBefore: W3C.CSS.WebkitBorderBefore
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitBorderBefore>> {
            styled(webkitBorderBefore)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitBoxReflect(
            _ webkitBoxReflect: W3C.CSS.WebkitBoxReflect
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitBoxReflect>> {
            styled(webkitBoxReflect)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitMaskBoxImage(
            _ webkitMaskBoxImage: W3C.CSS.WebkitMaskBoxImage
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitMaskBoxImage>> {
            styled(webkitMaskBoxImage)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitMaskComposite(
            _ webkitMaskComposite: W3C.CSS.WebkitMaskComposite
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitMaskComposite>> {
            styled(webkitMaskComposite)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitMaskPositionX(
            _ webkitMaskPositionX: W3C.CSS.WebkitMaskPositionX
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitMaskPositionX>> {
            styled(webkitMaskPositionX)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitMaskPositionY(
            _ webkitMaskPositionY: W3C.CSS.WebkitMaskPositionY
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitMaskPositionY>> {
            styled(webkitMaskPositionY)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitMaskRepeatX(
            _ webkitMaskRepeatX: W3C.CSS.WebkitMaskRepeatX
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitMaskRepeatX>> {
            styled(webkitMaskRepeatX)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitMaskRepeatY(
            _ webkitMaskRepeatY: W3C.CSS.WebkitMaskRepeatY
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitMaskRepeatY>> {
            styled(webkitMaskRepeatY)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTapHighlightColor(
            _ webkitTapHighlightColor: W3C.CSS.WebkitTapHighlightColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTapHighlightColor>> {
            styled(webkitTapHighlightColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTextFillColor(
            _ webkitTextFillColor: W3C.CSS.WebkitTextFillColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTextFillColor>> {
            styled(webkitTextFillColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTextSecurity(
            _ webkitTextSecurity: W3C.CSS.WebkitTextSecurity
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTextSecurity>> {
            styled(webkitTextSecurity)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTextStroke(
            _ webkitTextStroke: W3C.CSS.WebkitTextStroke
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTextStroke>> {
            styled(webkitTextStroke)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTextStrokeColor(
            _ webkitTextStrokeColor: W3C.CSS.WebkitTextStrokeColor
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTextStrokeColor>> {
            styled(webkitTextStrokeColor)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTextStrokeWidth(
            _ webkitTextStrokeWidth: W3C.CSS.WebkitTextStrokeWidth
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTextStrokeWidth>> {
            styled(webkitTextStrokeWidth)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func webkitTouchCallout(
            _ webkitTouchCallout: W3C.CSS.WebkitTouchCallout
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WebkitTouchCallout>> {
            styled(webkitTouchCallout)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func whiteSpace(
            _ whiteSpace: W3C.CSS.WhiteSpace
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WhiteSpace>> {
            styled(whiteSpace)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func whiteSpaceCollapse(
            _ whiteSpaceCollapse: W3C.CSS.WhiteSpaceCollapse
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WhiteSpaceCollapse>> {
            styled(whiteSpaceCollapse)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func widows(
            _ widows: W3C.CSS.Widows
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Widows>> {
            styled(widows)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func width(
            _ width: W3C.CSS.Width
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Width>> {
            styled(width)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func willChange(
            _ willChange: W3C.CSS.WillChange
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WillChange>> {
            styled(willChange)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func wordBreak(
            _ wordBreak: W3C.CSS.WordBreak
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WordBreak>> {
            styled(wordBreak)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func wordSpacing(
            _ wordSpacing: W3C.CSS.WordSpacing
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WordSpacing>> {
            styled(wordSpacing)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func writingMode(
            _ writingMode: W3C.CSS.WritingMode
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.WritingMode>> {
            styled(writingMode)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func x(
            _ x: W3C.CSS.X
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.X>> {
            styled(x)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func y(
            _ y: W3C.CSS.Y
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Y>> {
            styled(y)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func zIndex(
            _ zIndex: W3C.CSS.ZIndex
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ZIndex>> {
            styled(zIndex)
        }
    }

    extension HTML.CSS {
        @discardableResult
        public func zoom(
            _ zoom: W3C.CSS.Zoom
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Zoom>> {
            styled(zoom)
        }
    }

    extension HTML.CSS {

        @inlinable
        @discardableResult
        @HTML.Style.Builder
        public func text(
            align: W3C.CSS.TextAlign? = nil,
            decoration: W3C.CSS.TextDecoration? = nil,
            transform: W3C.CSS.TextTransform? = nil,
            overflow: W3C.CSS.TextOverflow? = nil
        ) -> HTML.CSS<some HTML.View> {
            base
                .inline(style: align)
                .inline(style: decoration)
                .inline(style: transform)
                .inline(style: overflow)
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func color(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Color.Property>> {
            inlineStyle(W3C.CSS.Color.Property.color(darkModeColor.value))
        }

        @discardableResult
        public func color(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Color.Property>> {
            color(CSS.Color(light: light, dark: dark))
        }

        @discardableResult
        public func backgroundColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundColor>> {
            inlineStyle(W3C.CSS.BackgroundColor.color(darkModeColor.value))
        }

        @discardableResult
        public func backgroundColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BackgroundColor>> {
            backgroundColor(CSS.Color(light: light, dark: dark))
        }

        @discardableResult
        public func border(
            width: W3C.CSS.BorderWidth,
            style: W3C.CSS.LineStyle,
            color: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Border>> {
            inlineStyle(W3C.CSS.Border(width: width, style: style, color: color.value))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func accentColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AccentColor>> {
            inlineStyle(W3C.CSS.AccentColor.color(darkModeColor.value))
        }

        @discardableResult
        public func accentColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.AccentColor>> {
            accentColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderBlockColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockColor>> {
            inlineStyle(W3C.CSS.BorderBlockColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderBlockColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockColor>> {
            borderBlockColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderBlockEndColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockEndColor>> {
            inlineStyle(W3C.CSS.BorderBlockEndColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderBlockEndColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockEndColor>> {
            borderBlockEndColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderBlockStartColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStartColor>> {
            inlineStyle(W3C.CSS.BorderBlockStartColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderBlockStartColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBlockStartColor>> {
            borderBlockStartColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderBottomColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomColor>> {
            inlineStyle(W3C.CSS.BorderBottomColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderBottomColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderBottomColor>> {
            borderBottomColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderColor>> {
            inlineStyle(W3C.CSS.BorderColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderColor>> {
            borderColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderInlineColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineColor>> {
            inlineStyle(W3C.CSS.BorderInlineColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderInlineColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineColor>> {
            borderInlineColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderInlineEndColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineEndColor>> {
            inlineStyle(W3C.CSS.BorderInlineEndColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderInlineEndColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineEndColor>> {
            borderInlineEndColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderInlineStartColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStartColor>> {
            inlineStyle(W3C.CSS.BorderInlineStartColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderInlineStartColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderInlineStartColor>> {
            borderInlineStartColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderLeftColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderLeftColor>> {
            inlineStyle(W3C.CSS.BorderLeftColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderLeftColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderLeftColor>> {
            borderLeftColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderRightColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRightColor>> {
            inlineStyle(W3C.CSS.BorderRightColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderRightColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderRightColor>> {
            borderRightColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func borderTopColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopColor>> {
            inlineStyle(W3C.CSS.BorderTopColor.color(darkModeColor.value))
        }

        @discardableResult
        public func borderTopColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.BorderTopColor>> {
            borderTopColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func caretColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CaretColor>> {
            inlineStyle(W3C.CSS.CaretColor.color(darkModeColor.value))
        }

        @discardableResult
        public func caretColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.CaretColor>> {
            caretColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func columnRuleColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnRuleColor>> {
            inlineStyle(W3C.CSS.ColumnRuleColor.color(darkModeColor.value))
        }

        @discardableResult
        public func columnRuleColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.ColumnRuleColor>> {
            columnRuleColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func fill(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Fill>> {
            inlineStyle(W3C.CSS.Fill.color(darkModeColor.value))
        }

        @discardableResult
        public func fill(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Fill>> {
            fill(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func floodColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FloodColor>> {
            inlineStyle(W3C.CSS.FloodColor.color(darkModeColor.value))
        }

        @discardableResult
        public func floodColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.FloodColor>> {
            floodColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func lightingColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LightingColor>> {
            inlineStyle(W3C.CSS.LightingColor.color(darkModeColor.value))
        }

        @discardableResult
        public func lightingColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.LightingColor>> {
            lightingColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func outlineColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OutlineColor>> {
            inlineStyle(W3C.CSS.OutlineColor.color(darkModeColor.value))
        }

        @discardableResult
        public func outlineColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.OutlineColor>> {
            outlineColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func stopColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StopColor>> {
            inlineStyle(W3C.CSS.StopColor.color(darkModeColor.value))
        }

        @discardableResult
        public func stopColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.StopColor>> {
            stopColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func stroke(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Stroke>> {
            inlineStyle(W3C.CSS.Stroke.color(darkModeColor.value))
        }

        @discardableResult
        public func stroke(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Stroke>> {
            stroke(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func textDecorationColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationColor>> {
            inlineStyle(W3C.CSS.TextDecorationColor.color(darkModeColor.value))
        }

        @discardableResult
        public func textDecorationColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextDecorationColor>> {
            textDecorationColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @discardableResult
        public func textEmphasisColor(
            _ darkModeColor: CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextEmphasisColor>> {
            inlineStyle(W3C.CSS.TextEmphasisColor.color(darkModeColor.value))
        }

        @discardableResult
        public func textEmphasisColor(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color
        ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.TextEmphasisColor>> {
            textEmphasisColor(CSS.Color(light: light, dark: dark))
        }
    }

    extension HTML.CSS {

        @inlinable
        @discardableResult
        public func frame(
            width: W3C.CSS.Width? = nil,
            height: W3C.CSS.Height? = nil,
            minWidth: W3C.CSS.MinWidth? = nil,
            minHeight: W3C.CSS.MinHeight? = nil,
            maxWidth: W3C.CSS.MaxWidth? = nil,
            maxHeight: W3C.CSS.MaxHeight? = nil
        ) -> HTML.CSS<some HTML.View> {
            var result = HTML.Erased(base)

            if let width {
                result = HTML.Erased(result.inline(style: width))
            }
            if let height {
                result = HTML.Erased(result.inline(style: height))
            }
            if let minWidth {
                result = HTML.Erased(result.inline(style: minWidth))
            }
            if let minHeight {
                result = HTML.Erased(result.inline(style: minHeight))
            }
            if let maxWidth {
                result = HTML.Erased(result.inline(style: maxWidth))
            }
            if let maxHeight {
                result = HTML.Erased(result.inline(style: maxHeight))
            }

            return HTML.CSS<HTML.Erased>(base: result)
        }
    }

    extension HTML.CSS {

        @inlinable
        @discardableResult
        public func gridContainer(
            columns: W3C.CSS.GridTemplateColumns? = nil,
            rows: W3C.CSS.GridTemplateRows? = nil,
            gap: W3C.CSS.Gap? = nil,
            rowGap: W3C.CSS.RowGap? = nil,
            columnGap: W3C.CSS.ColumnGap? = nil,
            justifyItems: W3C.CSS.JustifyItems? = nil,
            alignItems: W3C.CSS.AlignItems? = nil
        ) -> HTML.CSS<some HTML.View> {
            var result = HTML.Erased(base.inline(style: W3C.CSS.Display.grid))

            if let columns {
                result = HTML.Erased(result.inline(style: columns))
            }
            if let rows {
                result = HTML.Erased(result.inline(style: rows))
            }
            if let gap {
                result = HTML.Erased(result.inline(style: gap))
            }
            if let rowGap {
                result = HTML.Erased(result.inline(style: rowGap))
            }
            if let columnGap {
                result = HTML.Erased(result.inline(style: columnGap))
            }
            if let justifyItems {
                result = HTML.Erased(result.inline(style: justifyItems))
            }
            if let alignItems {
                result = HTML.Erased(result.inline(style: alignItems))
            }

            return HTML.CSS<HTML.Erased>(base: result)
        }
    }

    extension HTML.CSS {

        @inlinable
        @discardableResult
        public func gridItem(
            column: W3C.CSS.GridColumn? = nil,
            row: W3C.CSS.GridRow? = nil,
            columnStart: W3C.CSS.GridColumnStart? = nil,
            columnEnd: W3C.CSS.GridColumnEnd? = nil,
            rowStart: W3C.CSS.GridRowStart? = nil,
            rowEnd: W3C.CSS.GridRowEnd? = nil,
            justifySelf: W3C.CSS.JustifySelf? = nil,
            alignSelf: W3C.CSS.AlignSelf? = nil
        ) -> HTML.CSS<some HTML.View> {
            var result = HTML.Erased(base)

            if let column {
                result = HTML.Erased(result.inline(style: column))
            }
            if let row {
                result = HTML.Erased(result.inline(style: row))
            }
            if let columnStart {
                result = HTML.Erased(result.inline(style: columnStart))
            }
            if let columnEnd {
                result = HTML.Erased(result.inline(style: columnEnd))
            }
            if let rowStart {
                result = HTML.Erased(result.inline(style: rowStart))
            }
            if let rowEnd {
                result = HTML.Erased(result.inline(style: rowEnd))
            }
            if let justifySelf {
                result = HTML.Erased(result.inline(style: justifySelf))
            }
            if let alignSelf {
                result = HTML.Erased(result.inline(style: alignSelf))
            }

            return HTML.CSS<HTML.Erased>(base: result)
        }
    }

    extension HTML.CSS {

        @inlinable
        @discardableResult
        public func positioned(
            _ position: W3C.CSS.Position.Property,
            top: W3C.CSS.Top? = nil,
            right: W3C.CSS.Right? = nil,
            bottom: W3C.CSS.Bottom? = nil,
            left: W3C.CSS.Left? = nil,
            zIndex: W3C.CSS.ZIndex? = nil
        ) -> HTML.CSS<some HTML.View> {
            var result = HTML.Erased(base.inline(style: position))

            if let top {
                result = HTML.Erased(result.inline(style: top))
            }
            if let right {
                result = HTML.Erased(result.inline(style: right))
            }
            if let bottom {
                result = HTML.Erased(result.inline(style: bottom))
            }
            if let left {
                result = HTML.Erased(result.inline(style: left))
            }
            if let zIndex {
                result = HTML.Erased(result.inline(style: zIndex))
            }

            return HTML.CSS<HTML.Erased>(base: result)
        }

        @inlinable
        @discardableResult
        public func absoluteFill() -> HTML.CSS<some HTML.View> {
            self.positioned(
                .absolute,
                top: .px(0),
                right: .px(0),
                bottom: .px(0),
                left: .px(0)
            )
        }
    }

    extension HTML.CSS {

        @inlinable
        @discardableResult
        public func spacing(
            padding: W3C.CSS.Padding? = nil,
            margin: W3C.CSS.Margin? = nil
        ) -> HTML.CSS<some HTML.View> {
            var result = HTML.Erased(base)

            if let padding {
                result = HTML.Erased(result.inline(style: padding))
            }
            if let margin {
                result = HTML.Erased(result.inline(style: margin))
            }

            return HTML.CSS<HTML.Erased>(base: result)
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        public func flexContainer(
            direction: W3C.CSS.FlexDirection? = nil,
            wrap: W3C.CSS.FlexWrap? = nil,
            justification: W3C.CSS.JustifyContent? = nil,
            itemAlignment: W3C.CSS.AlignItems? = nil,
            rowGap: W3C.CSS.RowGap? = nil,
            columnGap: W3C.CSS.ColumnGap? = nil
        )
            -> HTML.CSS<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<
                            HTML.Styled<
                                HTML.Styled<
                                    HTML.Styled<HTML.Styled<Base, W3C.CSS.Display>, W3C.CSS.FlexDirection>, W3C.CSS.FlexWrap
                                >, W3C.CSS.JustifyContent
                            >, W3C.CSS.AlignItems
                        >, W3C.CSS.RowGap
                    >, W3C.CSS.ColumnGap
                >
            >
        {
            self
                .display(.flex)
                .inlineStyle(direction)
                .inlineStyle(wrap)
                .inlineStyle(justification)
                .inlineStyle(itemAlignment)
                .inlineStyle(rowGap)
                .inlineStyle(columnGap)
        }

        @discardableResult
        @inlinable
        public func flexItem(
            grow: W3C.CSS.FlexGrow? = nil,
            shrink: W3C.CSS.FlexShrink? = nil,
            basis: W3C.CSS.FlexBasis? = nil
        ) -> HTML.CSS<HTML.Styled<HTML.Styled<HTML.Styled<Base, W3C.CSS.FlexGrow>, W3C.CSS.FlexShrink>, W3C.CSS.FlexBasis>> {
            self
                .inlineStyle(grow)
                .inlineStyle(shrink)
                .inlineStyle(basis)
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        public func position(
            _ value: W3C.CSS.Position.Property,
            top: W3C.CSS.Top? = nil,
            right: W3C.CSS.Right? = nil,
            bottom: W3C.CSS.Bottom? = nil,
            left: W3C.CSS.Left? = nil
        )
            -> HTML.CSS<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<
                            HTML.Styled<HTML.Styled<Base, W3C.CSS.Position.Property>, W3C.CSS.Top>, W3C.CSS.Left
                        >, W3C.CSS.Right
                    >, W3C.CSS.Bottom
                >
            >
        {
            self
                .inlineStyle(value)
                .inlineStyle(top)
                .inlineStyle(left)
                .inlineStyle(right)
                .inlineStyle(bottom)
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        public func margin(
            block: W3C.CSS.LengthPercentage? = nil,
            inline: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<HTML.Styled<HTML.Styled<Base, W3C.CSS.MarginBlock>, W3C.CSS.MarginInline>> {
            HTML.CSS<_>(
                base:
                    base
                    .inline(style: block.map { W3C.CSS.MarginBlock.uniform($0) })
                    .inline(style: inline.map { W3C.CSS.MarginInline.single(.lengthPercentage($0)) })
            )
        }

        @discardableResult
        @inlinable
        public func margin(
            blockStart: W3C.CSS.LengthPercentage? = nil,
            blockEnd: W3C.CSS.LengthPercentage? = nil,
            inlineStart: W3C.CSS.LengthPercentage? = nil,
            inlineEnd: W3C.CSS.LengthPercentage? = nil
        )
            -> HTML.CSS<
                HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<Base, W3C.CSS.MarginBlockStart>, W3C.CSS.MarginBlockEnd>, W3C.CSS.MarginInlineStart>, W3C.CSS.MarginInlineEnd>
            >
        {
            HTML.CSS<_>(
                base:
                    base
                    .inline(style: blockStart.map { W3C.CSS.MarginBlockStart.lengthPercentage($0) })
                    .inline(style: blockEnd.map { W3C.CSS.MarginBlockEnd.lengthPercentage($0) })
                    .inline(style: inlineStart.map { W3C.CSS.MarginInlineStart.lengthPercentage($0) })
                    .inline(style: inlineEnd.map { W3C.CSS.MarginInlineEnd.lengthPercentage($0) })
            )
        }

        @discardableResult
        @inlinable
        public func padding(
            block: W3C.CSS.LengthPercentage? = nil,
            inline: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<HTML.Styled<HTML.Styled<Base, W3C.CSS.PaddingBlock>, W3C.CSS.PaddingInline>> {
            HTML.CSS<_>(
                base:
                    base
                    .inline(style: block.map { W3C.CSS.PaddingBlock.uniform($0) })
                    .inline(style: inline.map { W3C.CSS.PaddingInline.uniform($0) })
            )
        }

        @discardableResult
        @inlinable
        public func padding(
            blockStart: W3C.CSS.LengthPercentage? = nil,
            blockEnd: W3C.CSS.LengthPercentage? = nil,
            inlineStart: W3C.CSS.LengthPercentage? = nil,
            inlineEnd: W3C.CSS.LengthPercentage? = nil
        )
            -> HTML.CSS<
                HTML.Styled<
                    HTML.Styled<HTML.Styled<HTML.Styled<Base, W3C.CSS.PaddingBlockStart>, W3C.CSS.PaddingBlockEnd>, W3C.CSS.PaddingInlineStart>, W3C.CSS.PaddingInlineEnd
                >
            >
        {
            HTML.CSS<_>(
                base:
                    base
                    .inline(style: blockStart.map { W3C.CSS.PaddingBlockStart.lengthPercentage($0) })
                    .inline(style: blockEnd.map { W3C.CSS.PaddingBlockEnd.lengthPercentage($0) })
                    .inline(style: inlineStart.map { W3C.CSS.PaddingInlineStart.lengthPercentage($0) })
                    .inline(style: inlineEnd.map { W3C.CSS.PaddingInlineEnd.lengthPercentage($0) })
            )
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        public func positioned(
            _ position: W3C.CSS.Position.Property,
            insetBlockStart: W3C.CSS.InsetBlockStart? = nil,
            insetBlockEnd: W3C.CSS.InsetBlockEnd? = nil,
            insetInlineStart: W3C.CSS.InsetInlineStart? = nil,
            insetInlineEnd: W3C.CSS.InsetInlineEnd? = nil,
            zIndex: W3C.CSS.ZIndex? = nil
        )
            -> HTML.CSS<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<
                            HTML.Styled<HTML.Styled<HTML.Styled<Base, W3C.CSS.Position.Property>, W3C.CSS.InsetBlockStart>, W3C.CSS.InsetBlockEnd>, W3C.CSS.InsetInlineStart
                        >, W3C.CSS.InsetInlineEnd
                    >, W3C.CSS.ZIndex
                >
            >
        {
            HTML.CSS<_>(
                base:
                    base
                    .inline(style: position)
                    .inline(style: insetBlockStart)
                    .inline(style: insetBlockEnd)
                    .inline(style: insetInlineStart)
                    .inline(style: insetInlineEnd)
                    .inline(style: zIndex)
            )
        }

        @discardableResult
        @inlinable
        public func frame(
            inlineSize: W3C.CSS.InlineSize? = nil,
            blockSize: W3C.CSS.BlockSize? = nil,
            minInlineSize: W3C.CSS.MinInlineSize? = nil,
            minBlockSize: W3C.CSS.MinBlockSize? = nil,
            maxInlineSize: W3C.CSS.MaxInlineSize? = nil,
            maxBlockSize: W3C.CSS.MaxBlockSize? = nil
        )
            -> HTML.CSS<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<Base, W3C.CSS.InlineSize>, W3C.CSS.BlockSize>, W3C.CSS.MinInlineSize>, W3C.CSS.MinBlockSize>,
                        W3C.CSS.MaxInlineSize
                    >, W3C.CSS.MaxBlockSize
                >
            >
        {
            HTML.CSS<_>(
                base:
                    base
                    .inline(style: inlineSize)
                    .inline(style: blockSize)
                    .inline(style: minInlineSize)
                    .inline(style: minBlockSize)
                    .inline(style: maxInlineSize)
                    .inline(style: maxBlockSize)
            )
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        @HTML.Style.Builder
        public func margin(
            top: W3C.CSS.LengthPercentage? = nil,
            right: W3C.CSS.LengthPercentage? = nil,
            bottom: W3C.CSS.LengthPercentage? = nil,
            left: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<some HTML.View> {

            if let top, let right, let bottom, let left {

                if top == right && right == bottom && bottom == left {
                    base.inline(
                        style: W3C.CSS.Margin.all(top)
                    )
                } else if top == bottom && right == left {
                    base.inline(
                        style: W3C.CSS.Margin.verticalHorizontal(top, right)
                    )
                } else {
                    base.inline(
                        style: W3C.CSS.Margin.sides(
                            .lengthPercentage(top),
                            .lengthPercentage(right),
                            .lengthPercentage(bottom),
                            .lengthPercentage(left)
                        )
                    )
                }
            } else {
                base
                    .inline(style: top.map { W3C.CSS.MarginTop.lengthPercentage($0) })
                    .inline(style: right.map { W3C.CSS.MarginRight.lengthPercentage($0) })
                    .inline(style: bottom.map { W3C.CSS.MarginBottom.lengthPercentage($0) })
                    .inline(style: left.map { W3C.CSS.MarginLeft.lengthPercentage($0) })
            }
        }

        @discardableResult
        @inlinable
        @HTML.Style.Builder
        public func margin(
            vertical: W3C.CSS.LengthPercentage? = nil,
            horizontal: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<some HTML.View> {

            if let vertical, let horizontal {
                base.inline(
                    style: W3C.CSS.Margin.verticalHorizontal(vertical, horizontal)
                )
            } else if let vertical {

                base
                    .inline(style: W3C.CSS.MarginTop.lengthPercentage(vertical))
                    .inline(style: W3C.CSS.MarginBottom.lengthPercentage(vertical))
            } else if let horizontal {

                base
                    .inline(style: W3C.CSS.MarginRight.lengthPercentage(horizontal))
                    .inline(style: W3C.CSS.MarginLeft.lengthPercentage(horizontal))
            } else {
                base
            }
        }

        @discardableResult
        @inlinable
        @HTML.Style.Builder
        public func margin(
            top: W3C.CSS.LengthPercentage? = nil,
            horizontal: W3C.CSS.LengthPercentage? = nil,
            bottom: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<some HTML.View> {

            if let top, let horizontal, let bottom {
                base.inline(
                    style: W3C.CSS.Margin.topHorizontalBottom(
                        .lengthPercentage(top),
                        horizontal,
                        .lengthPercentage(bottom)
                    )
                )
            } else {

                base
                    .inline(style: top.map { W3C.CSS.MarginTop.lengthPercentage($0) })
                    .inline(style: horizontal.map { W3C.CSS.MarginRight.lengthPercentage($0) })
                    .inline(style: bottom.map { W3C.CSS.MarginBottom.lengthPercentage($0) })
                    .inline(style: horizontal.map { W3C.CSS.MarginLeft.lengthPercentage($0) })
            }
        }
    }

    extension HTML.CSS {

        @discardableResult
        @inlinable
        @HTML.Style.Builder
        public func padding(
            top: W3C.CSS.LengthPercentage? = nil,
            right: W3C.CSS.LengthPercentage? = nil,
            bottom: W3C.CSS.LengthPercentage? = nil,
            left: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<some HTML.View> {

            if let top, let right, let bottom, let left {

                if top == right && right == bottom && bottom == left {
                    base.inline(
                        style: W3C.CSS.Padding.all(top)
                    )
                } else if top == bottom && right == left {
                    base.inline(
                        style: W3C.CSS.Padding.verticalHorizontal(top, right)
                    )
                } else {
                    base.inline(
                        style: W3C.CSS.Padding.sides(top, right, bottom, left)
                    )
                }
            } else {
                base
                    .inline(style: top.map { W3C.CSS.PaddingTop.lengthPercentage($0) })
                    .inline(style: right.map { W3C.CSS.PaddingRight.lengthPercentage($0) })
                    .inline(style: bottom.map { W3C.CSS.PaddingBottom.lengthPercentage($0) })
                    .inline(style: left.map { W3C.CSS.PaddingLeft.lengthPercentage($0) })
            }
        }

        @discardableResult
        @inlinable
        @HTML.Style.Builder
        public func padding(
            vertical: W3C.CSS.LengthPercentage? = nil,
            horizontal: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<some HTML.View> {

            if let vertical, let horizontal {
                base.inline(
                    style: W3C.CSS.Padding.verticalHorizontal(vertical, horizontal)
                )
            } else if let vertical {

                base
                    .inline(style: W3C.CSS.PaddingTop.lengthPercentage(vertical))
                    .inline(style: W3C.CSS.PaddingBottom.lengthPercentage(vertical))
            } else if let horizontal {

                base
                    .inline(style: W3C.CSS.PaddingRight.lengthPercentage(horizontal))
                    .inline(style: W3C.CSS.PaddingLeft.lengthPercentage(horizontal))
            } else {
                base
            }
        }

        @discardableResult
        @inlinable
        @HTML.Style.Builder
        public func padding(
            top: W3C.CSS.LengthPercentage? = nil,
            horizontal: W3C.CSS.LengthPercentage? = nil,
            bottom: W3C.CSS.LengthPercentage? = nil
        ) -> HTML.CSS<some HTML.View> {

            if let top, let horizontal, let bottom {
                base.inline(
                    style: W3C.CSS.Padding.topHorizontalBottom(top, horizontal, bottom)
                )
            } else {

                base
                    .inline(style: top.map { W3C.CSS.PaddingTop.lengthPercentage($0) })
                    .inline(style: horizontal.map { W3C.CSS.PaddingRight.lengthPercentage($0) })
                    .inline(style: bottom.map { W3C.CSS.PaddingBottom.lengthPercentage($0) })
                    .inline(style: horizontal.map { W3C.CSS.PaddingLeft.lengthPercentage($0) })
            }
        }
    }

    extension HTML.CSS {
        @inlinable
        @discardableResult
        @HTML.Style.Builder
        public func border(
            _ border: CSS.Border?
        ) -> HTML.CSS<some HTML.View> {
            if let border {
                let value = [border.width?.description, border.style?.description, border.color?.value.description]
                    .compactMap { $0 }
                    .joined(separator: " ")
                let sides: Swift.Set<CSS.Border.Side> = border.sides ?? .init(CSS.Border.Side.allCases)

                if sides.count == CSS.Border.Side.allCases.count {
                    base.inline(style: HTML.Style.Raw<W3C.CSS.Border>(value))
                } else {
                    base
                        .inline(style: sides.contains(.top) ? HTML.Style.Raw<W3C.CSS.BorderTop>(value) : nil)
                        .inline(style: sides.contains(.right) ? HTML.Style.Raw<W3C.CSS.BorderRight>(value) : nil)
                        .inline(style: sides.contains(.bottom) ? HTML.Style.Raw<W3C.CSS.BorderBottom>(value) : nil)
                        .inline(style: sides.contains(.left) ? HTML.Style.Raw<W3C.CSS.BorderLeft>(value) : nil)
                }
            } else {
                base
            }
        }

        @inlinable
        @discardableResult
        public func border(
            _ sides: [CSS.Border.Side] = CSS.Border.Side.allCases,
            width: W3C.CSS.BorderWidth? = nil,
            style: W3C.CSS.LineStyle? = .solid,
            color: CSS.Color? = nil
        ) -> HTML.CSS<some HTML.View> {
            self.border(CSS.Border(sides: .init(sides), width: width, style: style, color: color))
        }
    }

    extension HTML.CSS {
        @discardableResult
        @inlinable
        public func font(
            _ font: CSS.Font
        )
            -> HTML.CSS<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<
                            HTML.Styled<
                                HTML.Styled<
                                    HTML.Styled<
                                        HTML.Styled<Base, W3C.CSS.FontFamily>,
                                        W3C.CSS.FontSize
                                    >,
                                    W3C.CSS.FontStretch
                                >,
                                W3C.CSS.FontStyle
                            >,
                            W3C.CSS.FontVariant
                        >,
                        W3C.CSS.FontWeight
                    >,
                    W3C.CSS.LineHeight
                >
            >
        {
            self
                .fontFamily(font.family)
                .fontSize(font.size)
                .fontStretch(font.stretch)
                .fontStyle(font.style)
                .fontVariant(font.variant)
                .fontWeight(font.weight)
                .lineHeight(font.lineHeight)
        }
    }

    extension HTML.CSS {
        @discardableResult
        @inlinable
        public func listStyle(
            _ listStyle: CSS.List.Style
        ) -> HTML.CSS<HTML.Styled<HTML.Styled<Base, W3C.CSS.ListStyle>, W3C.CSS.PaddingInlineStart>> {
            switch listStyle {
            case .reset:
                self
                    .listStyle(W3C.CSS.ListStyle.none)
                    .paddingInlineStart(.zero)

            case .style(let cssListStyle):
                self
                    .listStyle(cssListStyle)
                    .inlineStyle(W3C.CSS.PaddingInlineStart?.none)
            }
        }
    }

    extension HTML.CSS: Swift.Equatable where Base: Swift.Equatable {}
    extension HTML.CSS: Swift.Hashable where Base: Swift.Hashable {}
#endif
