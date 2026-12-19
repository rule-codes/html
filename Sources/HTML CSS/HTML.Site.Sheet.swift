#if CSS
    public import CSS

    extension HTML.Site {
        public enum Sheet {}
    }

    extension HTML.Site.Sheet {
        typealias Selector = W3C.CSS.Selector
        typealias Rule = W3C.CSS.Rule
        typealias Class = HTML.Site.Class
        typealias Variable = HTML.Theme.Variable

        public static let narrow = 640.0

        static let sans: W3C.CSS.FontFamily = .families([
            .generic(.systemUi), .generic(.appleSystem), .specific("Segoe UI"), .generic(.sansSerif),
        ])
        static let mono: W3C.CSS.FontFamily = .families([
            .generic(.uiMonospace), .specific("SFMono-Regular"), .specific("Menlo"), .specific("Consolas"), .generic(.monospace),
        ])

        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            ([W3C.CSS.Stylesheet(theme), base, parts, forms, listing] + more)
                .map(W3C.CSS.Stylesheet.Formatter().callAsFunction)
                .joined()
        }
    }

    extension HTML.Site.Sheet {
        public static let base = W3C.CSS.Stylesheet {
            Rule(Selector.universal) { $0.boxSizing(.borderBox) }
            Rule(Selector.type("html")) { $0.webkit(W3C.CSS.TextSizeAdjust.percentage(100)) }
            Rule(Selector.type("body")) {
                $0.margin(.px(0))
                    .background(.variable(Variable.page))
                    .color(.variable(Variable.ink))
                    .fontFamily(sans)
                    .fontSize(.px(16))
                    .lineHeight(.multiple(1.5))
                    .overflowWrap(.anywhere)
                    .webkitFontSmoothing(.antialiased)
                    .textRendering(.optimizeLegibility)
            }
            Rule(Selector.type("a")) {
                $0.color(.variable(Variable.accent)).textUnderlineOffset(.px(2))
            }
            Rule(
                Selector.type("a").pseudo(.focusVisible),
                Selector.type("button").pseudo(.focusVisible),
                Selector.type("summary").pseudo(.focusVisible),
                Selector.type("input").pseudo(.focusVisible),
                Selector.type("select").pseudo(.focusVisible),
                Selector.type("textarea").pseudo(.focusVisible)
            ) {
                $0.outline(.widthStyleColor(.px(2), .solid, .color(.variable(Variable.focus))))
                    .outlineOffset(.px(2))
            }
            Rule(Selector.type("h1")) {
                $0.fontSize(.rem(2.25))
                    .lineHeight(.multiple(1.15))
                    .letterSpacing(.em(-0.025))
                    .fontWeight(.number(600))
                    .textWrap(.balance)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.75)))
            }
            Rule(Selector.type("h2")) {
                $0.fontSize(.rem(1.5))
                    .lineHeight(.multiple(1.25))
                    .letterSpacing(.em(-0.025))
                    .fontWeight(.number(600))
                    .textWrap(.balance)
                    .margin(.topHorizontalBottom(.rem(2.5), .px(0), .rem(0.75)))
            }
            Rule(Selector.type("h3")) {
                $0.fontSize(.rem(1.0625))
                    .fontWeight(.number(600))
                    .margin(.topHorizontalBottom(.rem(1.5), .px(0), .rem(0.25)))
            }
            Rule(Selector.type("p")) { $0.margin(.topHorizontalBottom(.px(0), .px(0), .rem(1))) }
            Rule(
                Selector.type("code"),
                Selector.type("pre")
            ) { $0.fontFamily(mono) }
            Rule(Selector.type("label")) {
                $0.display(.block).margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.75)))
            }
        }
    }

    extension HTML.Site.Sheet {
        public static let parts = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.lead)) {
                $0.fontSize(.rem(1.25))
                    .lineHeight(.multiple(1.5))
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.soft)) {
                $0.color(.variable(Variable.soft)).fontSize(.px(14))
            }
            Rule(Selector.class(Class.action)) {
                $0.display(.inlineBlock)
                    .font(.global(.inherit))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
                    .fontWeight(.number(600))
                    .color(.variable(Variable.onInk))
                    .background(.variable(Variable.ink))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(8), .px(18)))
                    .margin(.sides(.px(0), .rem(0.5), .rem(0.5), .px(0)))
                    .textDecoration(.none)
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.action).class(Class.quiet)) {
                $0.color(.variable(Variable.ink))
                    .background(.variable(Variable.surface))
                    .fontWeight(.number(500))
            }
            Rule(Selector.class(Class.action).class(Class.quiet).pseudo(.hover)) {
                $0.background(.variable(Variable.deep))
            }
            Rule(Selector.class(Class.field)) {
                $0.font(.global(.inherit))
                    .lineHeight(.px(20))
                    .color(.variable(Variable.ink))
                    .background(.variable(Variable.surface))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(8), .px(16)))
                    .margin(.sides(.px(0), .rem(0.5), .rem(0.5), .px(0)))
                    .minWidth(.rem(14))
            }
            Rule(Selector.class(Class.chips)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.px(8))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1.5)))
            }
            Rule(Selector.class(Class.chips).descendant(Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(6), .px(14)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.surface))
                    .color(.variable(Variable.ink))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
                    .fontWeight(.number(500))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.chips).descendant(Selector.type("a").pseudo(.hover))) {
                $0.background(.variable(Variable.deep))
            }
            Rule(Selector.class(Class.chips).descendant(Selector.type("a").attribute("aria-current", .equal, "page"))) {
                $0.background(.variable(Variable.ink)).color(.variable(Variable.onInk))
            }
            Rule(Selector.class(Class.cards)) {
                $0.display(.grid)
                    .gridTemplateColumns(.autoFit([.minMax(.rem(16), .fr(1))]))
                    .gap(.rem(1))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(Selector.class(Class.card)) {
                $0.background(.variable(Variable.surface))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.rem(1.25))
            }
            Rule(Selector.class(Class.card).descendant(Selector.type("h3"))) { $0.marginTop(.px(0)) }
            Rule(
                Selector.class(Class.card).child(Selector.pseudo(.lastChild)),
                Selector.class(Class.note).child(Selector.pseudo(.lastChild))
            ) { $0.marginBottom(.px(0)) }
            Rule(Selector.class(Class.note)) {
                $0.border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.verticalHorizontal(.rem(1), .rem(1.25)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(Selector.class(Class.table)) {
                $0.borderCollapse(.collapse)
                    .width(.percent(100))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(
                Selector.class(Class.table).descendant(Selector.type("th")),
                Selector.class(Class.table).descendant(Selector.type("td"))
            ) {
                $0.textAlign(.left)
                    .verticalAlign(.top)
                    .padding(.sides(.rem(0.6), .rem(0.75), .rem(0.6), .px(0)))
                    .borderBottom(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
            }
            Rule(Selector.class(Class.table).descendant(Selector.type("th"))) {
                $0.fontSize(.px(14))
                    .fontWeight(.number(500))
                    .color(.variable(Variable.soft))
                    .whiteSpace(.nowrap)
                    .overflowWrap(.normal)
            }
            Rule(
                Selector.class(Class.table).descendant(Selector.type("th").class(Class.number)),
                Selector.class(Class.table).descendant(Selector.type("td").class(Class.number))
            ) {
                $0.textAlign(.right)
            }
            Rule(Selector.class(Class.number)) {
                $0.whiteSpace(.nowrap).fontVariantNumeric(.options([.tabularNums]))
            }
            Rule(Selector.class(Class.snippet)) {
                $0.position(.relative)
                    .clear(.both)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(Selector.class(Class.code)) {
                $0.background(.variable(Variable.surface))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.sides(.rem(1), .rem(3), .rem(1), .rem(1.25)))
                    .margin(.px(0))
                    .overflowX(.auto)
                    .overflowWrap(.normal)
                    .fontSize(.px(14))
                    .lineHeight(.multiple(1.5))
            }
            Rule(Selector.class(Class.Syntax.string)) { $0.color(.variable(Variable.Syntax.string)) }
            Rule(Selector.class(Class.Syntax.number)) { $0.color(.variable(Variable.Syntax.number)) }
            Rule(Selector.class(Class.Syntax.comment)) { $0.color(.variable(Variable.Syntax.comment)) }
            Rule(Selector.class(Class.Syntax.declaration)) { $0.color(.variable(Variable.Syntax.declaration)) }
            Rule(Selector.class(Class.Syntax.type)) { $0.color(.variable(Variable.Syntax.type)) }
            Rule(Selector.class(Class.Syntax.member)) { $0.color(.variable(Variable.Syntax.member)) }
            Rule(Selector.class(Class.Syntax.keyword)) { $0.color(.variable(Variable.Syntax.keyword)).fontWeight(.number(600)) }
            Rule(Selector.class(Class.copy)) {
                $0.position(.absolute)
                    .top(.px(8))
                    .right(.px(8))
                    .display(.inlineFlex)
                    .alignItems(.center)
                    .justifyContent(.center)
                    .width(.px(32))
                    .height(.px(32))
                    .padding(.px(0))
                    .color(.variable(Variable.soft))
                    .background(.none)
                    .border(.init(width: .px(0), style: W3C.CSS.LineStyle.none, color: .variable(Variable.line)))
                    .borderRadius(.init(radius: .px(8)))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.copy).pseudo(.hover)) {
                $0.color(.variable(Variable.ink))
                    .background(.variable(Variable.deep))
            }
            Rule(Selector.class(Class.sheets)) {
                $0.position(.relative)
                    .display(.block)
                    .width(.px(11))
                    .height(.px(11))
                    .marginTop(.px(4))
                    .marginLeft(.px(4))
                    .border(.init(width: .px(1.5), style: .solid, color: .currentColor))
                    .borderRadius(.init(radius: .px(3)))
            }
            Rule(Selector.class(Class.sheets).pseudo(Selector.Pseudo.Element.before)) {
                $0.content(.text(""))
                    .position(.absolute)
                    .top(.px(-5.5))
                    .left(.px(-5.5))
                    .width(.px(11))
                    .height(.px(11))
                    .borderTop(.init(width: .px(1.5), style: .solid, color: .currentColor))
                    .borderLeft(.init(width: .px(1.5), style: .solid, color: .currentColor))
                    .borderTopLeftRadius(.init(radius: .px(3)))
            }
            Rule(Selector.class(Class.copy).attribute("data-done").descendant(Selector.class(Class.sheets))) {
                $0.width(.px(6))
                    .height(.px(11))
                    .marginTop(.px(0))
                    .marginLeft(.px(0))
                    .border(.init(width: .px(0), style: .solid, color: .currentColor))
                    .borderRight(.init(width: .px(1.5), style: .solid, color: .currentColor))
                    .borderBottom(.init(width: .px(1.5), style: .solid, color: .currentColor))
                    .borderRadius(.init(radius: .px(0)))
                    .transform(.rotate(.deg(45)))
            }
            Rule(Selector.class(Class.copy).attribute("data-done").descendant(Selector.class(Class.sheets).pseudo(Selector.Pseudo.Element.before))) {
                $0.display(.none)
            }
            Rule(Selector.class(Class.label)) {
                $0.position(.absolute)
                    .top(.calc(.sum(.percentage(100), .px(6))))
                    .right(.px(0))
                    .padding(.verticalHorizontal(.px(4), .px(8)))
                    .borderRadius(.init(radius: .px(6)))
                    .background(.variable(Variable.ink))
                    .color(.variable(Variable.page))
                    .fontFamily(sans)
                    .fontSize(.px(12))
                    .lineHeight(.px(16))
                    .fontWeight(.number(500))
                    .whiteSpace(.nowrap)
                    .opacity(0)
                    .pointerEvents(.none)
                    .zIndex(.integer(2))
            }
            Rule(
                Selector.class(Class.copy).pseudo(.hover).descendant(Selector.class(Class.label)),
                Selector.class(Class.copy).pseudo(.focusVisible).descendant(Selector.class(Class.label)),
                Selector.class(Class.copy).attribute("data-done").descendant(Selector.class(Class.label))
            ) {
                $0.opacity(1)
            }
            Rule(Selector.class(Class.day)) { $0.display(.grid).gap(.px(12)).margin(.topHorizontalBottom(.px(4), .px(0), .px(20))) }
            Rule(Selector.class(Class.day).child(Selector.universal)) { $0.minWidth(.px(0)) }
            Rule(Selector.class(Class.dayname)) {
                $0.margin(.topHorizontalBottom(.px(8), .px(0), .px(0)))
                    .fontSize(.px(14))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(0.02))
                    .textTransform(.uppercase)
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.badge).descendant(Selector.type("a")), Selector.class(Class.badge).child(Selector.type("span"))) {
                $0.display(.inlineFlex)
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(3), .px(10)))
                    .background(.variable(Variable.deep))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
                    .fontSize(.px(13))
            }
            Rule(Selector.class(Class.badge).descendant(Selector.type("a")).pseudo(.hover)) { $0.background(.variable(Variable.line)) }
            Rule(
                Selector.class(Class.badge).descendant(Selector.type("a")).child(Selector.type("span")),
                Selector.class(Class.badge).child(Selector.type("span")).child(Selector.type("span"))
            ) { $0.display(.inlineFlex).gap(.px(6)).alignItems(.center) }
            Rule(Selector.class(Class.dot)) {
                $0.width(.px(8)).height(.px(8)).borderRadius(.init(radius: .percent(50))).background(.variable(Variable.faint)).flex(.none)
            }
            Rule(Selector.class(Class.state)) { $0.color(.variable(Variable.soft)) }
            Rule(Selector.class(Class.Badge.waiting).descendant(Selector.class(Class.dot))) { $0.background(.variable(Variable.warn)) }
            Rule(
                Selector.class(Class.Badge.approved).descendant(Selector.class(Class.dot)),
                Selector.class(Class.Badge.posted).descendant(Selector.class(Class.dot)),
                Selector.class(Class.Badge.held).descendant(Selector.class(Class.dot))
            ) { $0.background(.variable(Variable.ok)) }
            Rule(
                Selector.class(Class.Badge.failed).descendant(Selector.class(Class.dot)),
                Selector.class(Class.Badge.late).descendant(Selector.class(Class.dot))
            ) { $0.background(.variable(Variable.danger)) }
            Rule(Selector.class(Class.Badge.task).descendant(Selector.class(Class.dot))) { $0.background(.variable(Variable.accent)) }
            Rule(
                Selector.class(Class.Badge.failed).descendant(Selector.class(Class.state)),
                Selector.class(Class.Badge.late).descendant(Selector.class(Class.state))
            ) { $0.color(.variable(Variable.danger)) }
            Rule(Selector.class(Class.approval)) { $0.display(.flex).flexWrap(.wrap).gap(.double(.px(8), .px(14))).alignItems(.center) }
            Rule(Selector.class(Class.approval).descendant(Selector.type("form"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.deadline)) { $0.fontSize(.px(14)).color(.variable(Variable.warn)).fontWeight(.number(500)) }
            Rule(Selector.class(Class.ready)) { $0.fontSize(.px(14)).color(.variable(Variable.ok)) }
            Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                Rule(Selector.class(Class.table)) { $0.display(.block).overflowX(.auto) }
                Rule(Selector.class(Class.table).descendant(Selector.type("td"))) { $0.overflowWrap(.normal) }
            }
        }
    }

    extension HTML.Site.Sheet {
        public static let ring: W3C.CSS.BoxShadow = .shadow(
            .init(offsetX: .px(0), offsetY: .px(0), blurRadius: .px(0), spreadRadius: .px(2), color: .variable(HTML.Theme.Variable.focus))
        )

        public static func mixed(_ first: W3C.CSS.Color, _ share: Double, _ second: W3C.CSS.Color) -> W3C.CSS.Color {
            .mix(.rectangular(.srgb), first, second, 100 - share)
        }

        public static func face(
            _ weight: W3C.CSS.FontWeight,
            _ size: W3C.CSS.LengthPercentage,
            _ family: W3C.CSS.Variable<W3C.CSS.FontFamily>,
            line: W3C.CSS.LineHeight? = nil
        ) -> W3C.CSS.Font {
            .style(nil, nil, weight, .family(.variable(family)), .lengthPercentage(size), line)
        }
    }

    extension HTML.Site.Sheet {
        public static let forms = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.unseen)) {
                $0.position(.absolute)
                    .width(.px(1))
                    .height(.px(1))
                    .overflow(.hidden)
                    .clipPath(.inset(all: .percentage(50)))
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.input)) { $0.margin(.verticalHorizontal(.rem(0.75), .px(0))) }
            Rule(Selector.class(Class.input).child(Selector.type("label"))) {
                $0.display(.block).fontWeight(.number(600))
            }
            Rule(Selector.class(Class.hint)) {
                $0.color(.variable(Variable.soft)).fontSize(.px(Size.small)).margin(.topHorizontalBottom(.rem(0.1), .px(0), .px(0)))
            }
            Rule(Selector.class(Class.error)) {
                $0.color(.variable(Variable.danger))
                    .fontWeight(.number(600))
                    .fontSize(.px(15))
                    .margin(.topHorizontalBottom(.rem(0.25), .px(0), .px(0)))
            }
            Rule(Selector.class(Class.entry)) {
                $0.display(.block)
                    .width(.percent(100))
                    .minHeight(.rem(2.75))
                    .marginTop(.rem(0.4))
                    .font(.global(.inherit))
                    .padding(.verticalHorizontal(.rem(0.55), .rem(0.85)))
                    .border(.init(width: .px(1), style: .solid, color: .variable(Variable.soft)))
                    .borderRadius(.init(radius: .px(Corner.control)))
                    .background(.variable(Variable.page))
                    .color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.wrong).descendant(Selector.class(Class.entry))) {
                $0.border(.init(width: .px(2), style: .solid, color: .variable(Variable.danger)))
            }
            Rule(Selector.class(Class.digits)) {
                $0.maxWidth(.rem(11))
                    .fontFamily(mono)
                    .fontSize(.rem(1.25))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(0.2))
                    .fontVariantNumeric(.options([.tabularNums]))
            }
            Rule(Selector.class(Class.typed)) { $0.fontFamily(mono) }
            Rule(Selector.class(Class.notice)) {
                $0.border(.init(width: .px(1), style: .solid, color: .variable(Variable.danger)))
                    .borderLeftWidth(.px(4))
                    .color(.variable(Variable.danger))
                    .borderRadius(.init(radius: .px(10)))
                    .padding(.verticalHorizontal(.rem(0.6), .rem(0.8)))
                    .margin(.verticalHorizontal(.rem(1), .px(0)))
            }
            Rule(Selector.class(Class.notice).class(Class.done)) {
                $0.borderColor(.variable(Variable.ok)).color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.notice).pseudo(.empty)) { $0.display(.none) }
            Rule(Selector.class(Class.languages)) {
                $0.display(.inlineFlex).flexWrap(.wrap).gap(.px(4)).fontSize(.px(Size.small))
            }
            Rule(Selector.class(Class.languages).descendant(Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(4), .px(10)))
                    .borderRadius(.init(radius: .px(Corner.pill)))
                    .color(.variable(Variable.soft))
                    .fontWeight(.number(600))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.languages).descendant(Selector.type("a").attribute("aria-current"))) {
                $0.background(.variable(Variable.ink)).color(.variable(Variable.onInk))
            }
            Rule(Selector.class(Class.kicker)) {
                $0.color(.variable(Variable.soft))
                    .fontSize(.px(Size.small))
                    .fontWeight(.number(600))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.5)))
            }
            Rule(Selector.class(Class.version)) {
                $0.display(.flex).flexWrap(.wrap).gap(.double(.px(4), .px(12))).margin(.topHorizontalBottom(.px(0), .px(0), .rem(2)))
            }
            Rule(Selector.class(Class.legal).descendant(Selector.type("section"))) { $0.margin(.topHorizontalBottom(.px(0), .px(0), .rem(1.5))) }
        }

        public static let listing = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.listing)) {
                $0.listStyle(.none)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
                    .padding(.px(0))
                    .background(.variable(Variable.surface))
                    .borderRadius(.init(radius: .px(Corner.card)))
                    .overflow(.hidden)
            }
            Rule(Selector.class(Class.item)) {
                $0.scrollMarginTop(.px(96)).padding(.verticalHorizontal(.px(12), .px(16)))
            }
            Rule(Selector.class(Class.item).pseudo(.has([.child(Selector.type("details"))]))) { $0.padding(.px(0)) }
            Rule(Selector.class(Class.item).next(Selector.class(Class.item))) {
                $0.boxShadow(.shadow(.init(offsetX: .px(0), offsetY: .px(1), blurRadius: .px(0), color: .variable(Variable.line), isInset: true)))
            }
            Rule(Selector.class(Class.item).child(Selector.type("details")).child(Selector.type("summary"))) {
                $0.display(.grid)
                    .gridTemplateColumns(.tracks([.minMax(.px(0), .fr(1)), .auto]))
                    .gap(.px(12))
                    .alignItems(.center)
                    .padding(.verticalHorizontal(.px(12), .px(16)))
                    .cursor(.pointer)
                    .listStyle(.none)
            }
            Rule(Selector.class(Class.item).child(Selector.type("details")).child(Selector.type("summary").pseudo(Selector.Pseudo.Element.webkitDetailsMarker))) {
                $0.display(.none)
            }
            Rule(
                Selector.class(Class.item).child(Selector.type("details")).child(Selector.type("summary").pseudo(.hover)),
                Selector.class(Class.item).child(Selector.type("details").attribute("open")).child(Selector.type("summary"))
            ) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.headline)) { $0.display(.grid).gap(.px(4)).minWidth(.px(0)) }
            Rule(Selector.class(Class.heading)) {
                $0.fontSize(.px(Size.body)).fontWeight(.number(500)).lineHeight(.multiple(1.4)).overflowWrap(.anywhere)
            }
            Rule(Selector.class(Class.facts)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .alignItems(.center)
                    .gap(.double(.px(4), .px(8)))
                    .color(.variable(Variable.soft))
                    .fontSize(.px(Size.note))
                    .lineHeight(.multiple(1.4))
            }
            Rule(Selector.class(Class.more)) { $0.color(.variable(Variable.soft)).fontSize(.px(Size.body)).lineHeight(.multiple(1)) }
            Rule(Selector.type("details").attribute("open").child(Selector.type("summary")).child(Selector.class(Class.more))) {
                $0.transform(.rotate(.deg(180)))
            }
            Rule(Selector.class(Class.opened)) {
                $0.display(.grid)
                    .gap(.px(12))
                    .padding(.sides(.px(4), .px(16), .px(16), .px(16)))
                    .background(.variable(Variable.deep))
            }
            Rule(Selector.class(Class.actions)) {
                $0.display(.flex).flexWrap(.wrap).alignItems(.center).gap(.px(8))
            }
            Rule(Selector.class(Class.count)) {
                $0.display(.inlineGrid)
                    .placeItems(.center)
                    .minWidth(.px(18))
                    .height(.px(18))
                    .marginLeft(.px(6))
                    .padding(.verticalHorizontal(.px(0), .px(6)))
                    .borderRadius(.init(radius: .px(Corner.pill)))
                    .background(.variable(Variable.ink))
                    .color(.variable(Variable.onInk))
                    .fontSize(.px(Size.caption))
                    .fontWeight(.number(600))
                    .fontVariantNumeric(.options([.tabularNums]))
            }
        }
    }
#endif
