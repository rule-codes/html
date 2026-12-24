#if Site
    public import CSS
    public import HTML

    extension HTML.Site {
        public enum Sheet {}
    }

    extension HTML.Site.Sheet {

        public static let narrow = 640.0

        static let sans: W3C.CSS.FontFamily = .families([
            .generic(.systemUi), .generic(.appleSystem), .specific("Segoe UI"), .generic(.sansSerif),
        ])
        static let mono: W3C.CSS.FontFamily = .families([
            .generic(.uiMonospace), .specific("SFMono-Regular"), .specific("Menlo"), .specific("Consolas"), .generic(.monospace),
        ])

        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            ([W3C.CSS.Stylesheet(theme), base, parts, forms, listing, gallery] + more)
                .map(W3C.CSS.Stylesheet.Formatter().callAsFunction)
                .joined()
        }
    }

    extension HTML.Site.Sheet {
        public static let base = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.universal) { $0.boxSizing(.borderBox) }
            W3C.CSS.Rule(W3C.CSS.Selector.type("html")) { $0.webkit(W3C.CSS.TextSizeAdjust.percentage(100)) }
            W3C.CSS.Rule(W3C.CSS.Selector.type("body")) {
                $0.margin(.px(0))
                    .background(.variable(HTML.Theme.Variable.page))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontFamily(sans)
                    .fontSize(.px(16))
                    .lineHeight(.multiple(1.5))
                    .overflowWrap(.anywhere)
                    .webkitFontSmoothing(.antialiased)
                    .textRendering(.optimizeLegibility)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.type("a")) {
                $0.color(.variable(HTML.Theme.Variable.accent)).textUnderlineOffset(.px(2))
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.type("a").pseudo(.focusVisible),
                W3C.CSS.Selector.type("button").pseudo(.focusVisible),
                W3C.CSS.Selector.type("summary").pseudo(.focusVisible),
                W3C.CSS.Selector.type("input").pseudo(.focusVisible),
                W3C.CSS.Selector.type("select").pseudo(.focusVisible),
                W3C.CSS.Selector.type("textarea").pseudo(.focusVisible)
            ) {
                $0.outline(.widthStyleColor(.px(2), .solid, .color(.variable(HTML.Theme.Variable.focus))))
                    .outlineOffset(.px(2))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.type("h1")) {
                $0.fontSize(.rem(2.25))
                    .lineHeight(.multiple(1.15))
                    .letterSpacing(.em(-0.025))
                    .fontWeight(.number(600))
                    .textWrap(.balance)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.75)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.type("h2")) {
                $0.fontSize(.rem(1.5))
                    .lineHeight(.multiple(1.25))
                    .letterSpacing(.em(-0.025))
                    .fontWeight(.number(600))
                    .textWrap(.balance)
                    .margin(.topHorizontalBottom(.rem(2.5), .px(0), .rem(0.75)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.type("h3")) {
                $0.fontSize(.rem(1.0625))
                    .fontWeight(.number(600))
                    .margin(.topHorizontalBottom(.rem(1.5), .px(0), .rem(0.25)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.type("p")) { $0.margin(.topHorizontalBottom(.px(0), .px(0), .rem(1))) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.type("code"),
                W3C.CSS.Selector.type("pre")
            ) { $0.fontFamily(mono) }
            W3C.CSS.Rule(W3C.CSS.Selector.type("label")) {
                $0.display(.block).margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.75)))
            }
        }
    }

    extension HTML.Site.Sheet {
        public static let parts = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.lead)) {
                $0.fontSize(.rem(1.25))
                    .lineHeight(.multiple(1.5))
                    .color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.soft)) {
                $0.color(.variable(HTML.Theme.Variable.soft)).fontSize(.px(14))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.action)) {
                $0.display(.inlineBlock)
                    .font(.global(.inherit))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
                    .fontWeight(.number(600))
                    .color(.variable(HTML.Theme.Variable.onInk))
                    .background(.variable(HTML.Theme.Variable.ink))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(8), .px(18)))
                    .margin(.sides(.px(0), .rem(0.5), .rem(0.5), .px(0)))
                    .textDecoration(.none)
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.action).class(HTML.Site.Class.quiet)) {
                $0.color(.variable(HTML.Theme.Variable.ink))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .fontWeight(.number(500))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.action).class(HTML.Site.Class.quiet).pseudo(.hover)) {
                $0.background(.variable(HTML.Theme.Variable.deep))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.field)) {
                $0.font(.global(.inherit))
                    .lineHeight(.px(20))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(8), .px(16)))
                    .margin(.sides(.px(0), .rem(0.5), .rem(0.5), .px(0)))
                    .minWidth(.rem(14))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chips)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.px(8))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1.5)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chips).descendant(W3C.CSS.Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(6), .px(14)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
                    .fontWeight(.number(500))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chips).descendant(W3C.CSS.Selector.type("a").pseudo(.hover))) {
                $0.background(.variable(HTML.Theme.Variable.deep))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chips).descendant(W3C.CSS.Selector.type("a").attribute("aria-current", .equal, "page"))) {
                $0.background(.variable(HTML.Theme.Variable.ink)).color(.variable(HTML.Theme.Variable.onInk))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.cards)) {
                $0.display(.grid)
                    .gridTemplateColumns(.autoFit([.minMax(.rem(16), .fr(1))]))
                    .gap(.rem(1))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.card)) {
                $0.background(.variable(HTML.Theme.Variable.surface))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.rem(1.25))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.card).descendant(W3C.CSS.Selector.type("h3"))) { $0.marginTop(.px(0)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.card).child(W3C.CSS.Selector.pseudo(.lastChild)),
                W3C.CSS.Selector.class(HTML.Site.Class.note).child(W3C.CSS.Selector.pseudo(.lastChild))
            ) { $0.marginBottom(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.note)) {
                $0.border(.init(width: .px(1), style: .solid, color: .variable(HTML.Theme.Variable.line)))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.verticalHorizontal(.rem(1), .rem(1.25)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.table)) {
                $0.borderCollapse(.collapse)
                    .width(.percent(100))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.table).descendant(W3C.CSS.Selector.type("th")),
                W3C.CSS.Selector.class(HTML.Site.Class.table).descendant(W3C.CSS.Selector.type("td"))
            ) {
                $0.textAlign(.left)
                    .verticalAlign(.top)
                    .padding(.sides(.rem(0.6), .rem(0.75), .rem(0.6), .px(0)))
                    .borderBottom(.init(width: .px(1), style: .solid, color: .variable(HTML.Theme.Variable.line)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.table).descendant(W3C.CSS.Selector.type("th"))) {
                $0.fontSize(.px(14))
                    .fontWeight(.number(500))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .whiteSpace(.nowrap)
                    .overflowWrap(.normal)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.table).descendant(W3C.CSS.Selector.type("th").class(HTML.Site.Class.number)),
                W3C.CSS.Selector.class(HTML.Site.Class.table).descendant(W3C.CSS.Selector.type("td").class(HTML.Site.Class.number))
            ) {
                $0.textAlign(.right)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.number)) {
                $0.whiteSpace(.nowrap).fontVariantNumeric(.options([.tabularNums]))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.snippet)) {
                $0.position(.relative)
                    .clear(.both)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.code)) {
                $0.background(.variable(HTML.Theme.Variable.surface))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.sides(.rem(1), .rem(3), .rem(1), .rem(1.25)))
                    .margin(.px(0))
                    .overflowX(.auto)
                    .overflowWrap(.normal)
                    .fontSize(.px(14))
                    .lineHeight(.multiple(1.5))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.string)) { $0.color(.variable(HTML.Theme.Variable.Syntax.string)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.number)) { $0.color(.variable(HTML.Theme.Variable.Syntax.number)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.comment)) { $0.color(.variable(HTML.Theme.Variable.Syntax.comment)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.declaration)) { $0.color(.variable(HTML.Theme.Variable.Syntax.declaration)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.type)) { $0.color(.variable(HTML.Theme.Variable.Syntax.type)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.member)) { $0.color(.variable(HTML.Theme.Variable.Syntax.member)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Syntax.keyword)) { $0.color(.variable(HTML.Theme.Variable.Syntax.keyword)).fontWeight(.number(600)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.copy)) {
                $0.position(.absolute)
                    .top(.px(8))
                    .right(.px(8))
                    .display(.inlineFlex)
                    .alignItems(.center)
                    .justifyContent(.center)
                    .width(.px(32))
                    .height(.px(32))
                    .padding(.px(0))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .background(.none)
                    .border(.init(width: .px(0), style: W3C.CSS.LineStyle.none, color: .variable(HTML.Theme.Variable.line)))
                    .borderRadius(.init(radius: .px(8)))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.copy).pseudo(.hover)) {
                $0.color(.variable(HTML.Theme.Variable.ink))
                    .background(.variable(HTML.Theme.Variable.deep))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sheets)) {
                $0.position(.relative)
                    .display(.block)
                    .width(.px(11))
                    .height(.px(11))
                    .marginTop(.px(4))
                    .marginLeft(.px(4))
                    .border(.init(width: .px(1.5), style: .solid, color: .currentColor))
                    .borderRadius(.init(radius: .px(3)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sheets).pseudo(W3C.CSS.Selector.Pseudo.Element.before)) {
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
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.copy).attribute("data-done").descendant(W3C.CSS.Selector.class(HTML.Site.Class.sheets))) {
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
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.copy).attribute("data-done").descendant(W3C.CSS.Selector.class(HTML.Site.Class.sheets).pseudo(W3C.CSS.Selector.Pseudo.Element.before)))
            {
                $0.display(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.label)) {
                $0.position(.absolute)
                    .top(.calc(.sum(.percentage(100), .px(6))))
                    .right(.px(0))
                    .padding(.verticalHorizontal(.px(4), .px(8)))
                    .borderRadius(.init(radius: .px(6)))
                    .background(.variable(HTML.Theme.Variable.ink))
                    .color(.variable(HTML.Theme.Variable.page))
                    .fontFamily(sans)
                    .fontSize(.px(12))
                    .lineHeight(.px(16))
                    .fontWeight(.number(500))
                    .whiteSpace(.nowrap)
                    .opacity(0)
                    .pointerEvents(.none)
                    .zIndex(.integer(2))
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.copy).pseudo(.hover).descendant(W3C.CSS.Selector.class(HTML.Site.Class.label)),
                W3C.CSS.Selector.class(HTML.Site.Class.copy).pseudo(.focusVisible).descendant(W3C.CSS.Selector.class(HTML.Site.Class.label)),
                W3C.CSS.Selector.class(HTML.Site.Class.copy).attribute("data-done").descendant(W3C.CSS.Selector.class(HTML.Site.Class.label))
            ) {
                $0.opacity(1)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.day)) { $0.display(.grid).gap(.px(12)).margin(.topHorizontalBottom(.px(4), .px(0), .px(20))) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.day).child(W3C.CSS.Selector.universal)) { $0.minWidth(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.dayname)) {
                $0.margin(.topHorizontalBottom(.px(8), .px(0), .px(0)))
                    .fontSize(.px(14))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(0.02))
                    .textTransform(.uppercase)
                    .color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.badge).descendant(W3C.CSS.Selector.type("a")), W3C.CSS.Selector.class(HTML.Site.Class.badge).child(W3C.CSS.Selector.type("span"))) {
                $0.display(.inlineFlex)
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(3), .px(10)))
                    .background(.variable(HTML.Theme.Variable.deep))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
                    .fontSize(.px(13))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.badge).descendant(W3C.CSS.Selector.type("a")).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.line)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.badge).descendant(W3C.CSS.Selector.type("a")).child(W3C.CSS.Selector.type("span")),
                W3C.CSS.Selector.class(HTML.Site.Class.badge).child(W3C.CSS.Selector.type("span")).child(W3C.CSS.Selector.type("span"))
            ) { $0.display(.inlineFlex).gap(.px(6)).alignItems(.center) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.dot)) {
                $0.width(.px(8)).height(.px(8)).borderRadius(.init(radius: .percent(50))).background(.variable(HTML.Theme.Variable.faint)).flex(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.state)) { $0.color(.variable(HTML.Theme.Variable.soft)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Badge.waiting).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot))) { $0.background(.variable(HTML.Theme.Variable.warn)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.approved).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot)),
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.posted).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot)),
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.held).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot))
            ) { $0.background(.variable(HTML.Theme.Variable.ok)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.failed).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot)),
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.late).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot))
            ) { $0.background(.variable(HTML.Theme.Variable.danger)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.Badge.task).descendant(W3C.CSS.Selector.class(HTML.Site.Class.dot))) { $0.background(.variable(HTML.Theme.Variable.accent)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.failed).descendant(W3C.CSS.Selector.class(HTML.Site.Class.state)),
                W3C.CSS.Selector.class(HTML.Site.Class.Badge.late).descendant(W3C.CSS.Selector.class(HTML.Site.Class.state))
            ) { $0.color(.variable(HTML.Theme.Variable.danger)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.approval)) { $0.display(.flex).flexWrap(.wrap).gap(.double(.px(8), .px(14))).alignItems(.center) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.approval).descendant(W3C.CSS.Selector.type("form"))) { $0.margin(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.deadline)) { $0.fontSize(.px(14)).color(.variable(HTML.Theme.Variable.warn)).fontWeight(.number(500)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.ready)) { $0.fontSize(.px(14)).color(.variable(HTML.Theme.Variable.ok)) }
            W3C.CSS.Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.table)) { $0.display(.block).overflowX(.auto) }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.table).descendant(W3C.CSS.Selector.type("td"))) { $0.overflowWrap(.normal) }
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
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.unseen)) {
                $0.position(.absolute)
                    .width(.px(1))
                    .height(.px(1))
                    .overflow(.hidden)
                    .clipPath(.inset(all: .percentage(50)))
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.input)) { $0.margin(.verticalHorizontal(.rem(0.75), .px(0))) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.input).child(W3C.CSS.Selector.type("label"))) {
                $0.display(.block).fontWeight(.number(600))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.hint)) {
                $0.color(.variable(HTML.Theme.Variable.soft)).fontSize(.px(Size.small)).margin(.topHorizontalBottom(.rem(0.1), .px(0), .px(0)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.error)) {
                $0.color(.variable(HTML.Theme.Variable.danger))
                    .fontWeight(.number(600))
                    .fontSize(.px(15))
                    .margin(.topHorizontalBottom(.rem(0.25), .px(0), .px(0)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.entry)) {
                $0.display(.block)
                    .width(.percent(100))
                    .minHeight(.rem(2.75))
                    .marginTop(.rem(0.4))
                    .font(.global(.inherit))
                    .padding(.verticalHorizontal(.rem(0.55), .rem(0.85)))
                    .border(.init(width: .px(1), style: .solid, color: .variable(HTML.Theme.Variable.soft)))
                    .borderRadius(.init(radius: .px(Corner.control)))
                    .background(.variable(HTML.Theme.Variable.page))
                    .color(.variable(HTML.Theme.Variable.ink))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.wrong).descendant(W3C.CSS.Selector.class(HTML.Site.Class.entry))) {
                $0.border(.init(width: .px(2), style: .solid, color: .variable(HTML.Theme.Variable.danger)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.digits)) {
                $0.maxWidth(.rem(11))
                    .fontFamily(mono)
                    .fontSize(.rem(1.25))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(0.2))
                    .fontVariantNumeric(.options([.tabularNums]))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.typed)) { $0.fontFamily(mono) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.notice)) {
                $0.border(.init(width: .px(1), style: .solid, color: .variable(HTML.Theme.Variable.danger)))
                    .borderLeftWidth(.px(4))
                    .color(.variable(HTML.Theme.Variable.danger))
                    .borderRadius(.init(radius: .px(10)))
                    .padding(.verticalHorizontal(.rem(0.6), .rem(0.8)))
                    .margin(.verticalHorizontal(.rem(1), .px(0)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.notice).class(HTML.Site.Class.done)) {
                $0.borderColor(.variable(HTML.Theme.Variable.ok)).color(.variable(HTML.Theme.Variable.ink))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.notice).pseudo(.empty)) { $0.display(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.languages)) {
                $0.display(.inlineFlex).flexWrap(.wrap).gap(.px(4)).fontSize(.px(Size.small))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.languages).descendant(W3C.CSS.Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(4), .px(10)))
                    .borderRadius(.init(radius: .px(Corner.pill)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontWeight(.number(600))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.languages).descendant(W3C.CSS.Selector.type("a").attribute("aria-current"))) {
                $0.background(.variable(HTML.Theme.Variable.ink)).color(.variable(HTML.Theme.Variable.onInk))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.kicker)) {
                $0.color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(Size.small))
                    .fontWeight(.number(600))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.5)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.version)) {
                $0.display(.flex).flexWrap(.wrap).gap(.double(.px(4), .px(12))).margin(.topHorizontalBottom(.px(0), .px(0), .rem(2)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.legal).descendant(W3C.CSS.Selector.type("section"))) { $0.margin(.topHorizontalBottom(.px(0), .px(0), .rem(1.5))) }
        }

        public static let listing = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.listing)) {
                $0.listStyle(.none)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
                    .padding(.px(0))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .borderRadius(.init(radius: .px(Corner.card)))
                    .overflow(.hidden)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.item)) {
                $0.scrollMarginTop(.px(96)).padding(.verticalHorizontal(.px(12), .px(16)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.item).pseudo(.has([.child(W3C.CSS.Selector.type("details"))]))) { $0.padding(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.item).next(W3C.CSS.Selector.class(HTML.Site.Class.item))) {
                $0.boxShadow(.shadow(.init(offsetX: .px(0), offsetY: .px(1), blurRadius: .px(0), color: .variable(HTML.Theme.Variable.line), isInset: true)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.item).child(W3C.CSS.Selector.type("details")).child(W3C.CSS.Selector.type("summary"))) {
                $0.display(.grid)
                    .gridTemplateColumns(.tracks([.minMax(.px(0), .fr(1)), .auto]))
                    .gap(.px(12))
                    .alignItems(.center)
                    .padding(.verticalHorizontal(.px(12), .px(16)))
                    .cursor(.pointer)
                    .listStyle(.none)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.item).child(W3C.CSS.Selector.type("details")).child(W3C.CSS.Selector.type("summary").pseudo(W3C.CSS.Selector.Pseudo.Element.webkitDetailsMarker))
            ) {
                $0.display(.none)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.item).child(W3C.CSS.Selector.type("details")).child(W3C.CSS.Selector.type("summary").pseudo(.hover)),
                W3C.CSS.Selector.class(HTML.Site.Class.item).child(W3C.CSS.Selector.type("details").attribute("open")).child(W3C.CSS.Selector.type("summary"))
            ) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.headline)) { $0.display(.grid).gap(.px(4)).minWidth(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.heading)) {
                $0.fontSize(.px(Size.body)).fontWeight(.number(500)).lineHeight(.multiple(1.4)).overflowWrap(.anywhere)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.facts)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .alignItems(.center)
                    .gap(.double(.px(4), .px(8)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(Size.note))
                    .lineHeight(.multiple(1.4))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.more)) { $0.color(.variable(HTML.Theme.Variable.soft)).fontSize(.px(Size.body)).lineHeight(.multiple(1)) }
            W3C.CSS.Rule(W3C.CSS.Selector.type("details").attribute("open").child(W3C.CSS.Selector.type("summary")).child(W3C.CSS.Selector.class(HTML.Site.Class.more))) {
                $0.transform(.rotate(.deg(180)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.opened)) {
                $0.display(.grid)
                    .gap(.px(12))
                    .padding(.sides(.px(4), .px(16), .px(16), .px(16)))
                    .background(.variable(HTML.Theme.Variable.deep))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.actions)) {
                $0.display(.flex).flexWrap(.wrap).alignItems(.center).gap(.px(8))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.count)) {
                $0.display(.inlineGrid)
                    .placeItems(.center)
                    .minWidth(.px(18))
                    .height(.px(18))
                    .marginLeft(.px(6))
                    .padding(.verticalHorizontal(.px(0), .px(6)))
                    .borderRadius(.init(radius: .px(Corner.pill)))
                    .background(.variable(HTML.Theme.Variable.ink))
                    .color(.variable(HTML.Theme.Variable.onInk))
                    .fontSize(.px(Size.caption))
                    .fontWeight(.number(600))
                    .fontVariantNumeric(.options([.tabularNums]))
            }
        }
    }
#endif
