#if Site
    public import CSS
    public import HTML_CSS

    extension HTML.Site.Frame {
        public enum Sheet {}
    }

    extension HTML.Site.Frame.Sheet {

        public static let side = 260.0
        public static let rail = 52.0
        public static let text = 46.0
        public static let wide = 72.0
        public static let narrow = 760.0

        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            HTML.Site.Sheet.text(theme, adding: [shell, railed, drawn, finder, settings, scrolled] + more)
        }

        static let plain = text(.plain)

        static let root = W3C.CSS.Selector.pseudo(.root)
        static let scripted = W3C.CSS.Selector.class("js")
        static func collapsed(_ selector: W3C.CSS.Selector) -> W3C.CSS.Selector {
            W3C.CSS.Selector.class(HTML.Site.Class.sideless).descendant(selector)
        }
        static let reached = W3C.CSS.Selector.Pseudo.Class.is([.pseudo(.hover), .pseudo(.focusVisible)])
        static let brand = W3C.CSS.Selector.class(HTML.Site.Class.brand)
        static let toggle = W3C.CSS.Selector.attribute("data-site-side")
        static let row = W3C.CSS.Selector.class(HTML.Site.Class.row)
        static let dark = W3C.CSS.Selector.attribute("data-theme", .equal, "dark")
        static let light = W3C.CSS.Selector.attribute("data-theme", .equal, "light")
        static let bottom: W3C.CSS.Calculation = .maximum([.px(8), .environment(.safeAreaInsetBottom, fallback: .px(0))])

        static func eased(_ property: W3C.CSS.Declaration.Name, _ duration: W3C.CSS.Time) -> W3C.CSS.Transition {
            W3C.CSS.Transition(property: .custom(property), duration: duration, timingFunction: .init(.variable(HTML.Site.Frame.Variable.ease)))
        }

        static func shadow(_ near: Double, _ far: Double) -> W3C.CSS.BoxShadow {
            .multiple([
                .init(offsetX: .px(0), offsetY: .px(6), blurRadius: .px(20), color: .rgba(0, 0, 0, near)),
                .init(offsetX: .px(0), offsetY: .px(24), blurRadius: .px(60), spreadRadius: .px(-12), color: .rgba(0, 0, 0, far)),
            ])
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let shell = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(root) {
                $0.set(HTML.Site.Frame.Variable.pop, shadow(0.1, 0.22))
                    .set(HTML.Site.Frame.Variable.ease, .cubicBezier(0.4, 0, 0.2, 1))
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.prefersColorScheme(.dark)) {
                W3C.CSS.Rule(root.pseudo(.not([light]))) { $0.set(HTML.Site.Frame.Variable.pop, shadow(0.5, 0.8)) }
            }
            W3C.CSS.Rule(root.attribute("data-theme", .equal, "dark")) { $0.set(HTML.Site.Frame.Variable.pop, shadow(0.5, 0.8)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.shell)) {
                $0.set(HTML.Site.Frame.Variable.side, .calculation(.sum(.px(side), .environment(.safeAreaInsetLeft, fallback: .px(0)))))
                    .display(.grid)
                    .gridTemplateColumns(.tracks([.length(.variable(HTML.Site.Frame.Variable.side)), .minMax(.px(0), .fr(1))]))
                    .minHeight(.dvh(100))
                    .transition(eased("grid-template-columns", .s(0.28)))
            }
            W3C.CSS.Rule(
                root.pseudo(.not([W3C.CSS.Selector.class(HTML.Site.Class.settled)])).descendant(W3C.CSS.Selector.class(HTML.Site.Class.shell)),
                root.pseudo(.not([W3C.CSS.Selector.class(HTML.Site.Class.settled)])).descendant(W3C.CSS.Selector.class(HTML.Site.Class.shell)).descendant(W3C.CSS.Selector.universal)
            ) { $0.transition(.none).important().animation(.none).important() }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.shell).descendant(W3C.CSS.Selector.type("button")),
                W3C.CSS.Selector.class(HTML.Site.Class.shell).descendant(W3C.CSS.Selector.type("textarea"))
            ) { $0.font(.global(.inherit)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.shell).descendant(
                    W3C.CSS.Selector.pseudo(.`is`([W3C.CSS.Selector.type("button"), W3C.CSS.Selector.type("a"), W3C.CSS.Selector.type("summary")])).pseudo(.focusVisible)
                )
            ) {
                $0.outline(.widthStyleColor(.px(2), .solid, .color(.variable(HTML.Theme.Variable.focus))))
                    .outlineOffset(.px(2))
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.shell).descendant(W3C.CSS.Selector.pseudo(.`is`([W3C.CSS.Selector.type("button"), W3C.CSS.Selector.type("summary")])).pseudo(.active))
            ) { $0.opacity(0.7) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.side)) {
                $0.display(.flex)
                    .flexDirection(.column)
                    .position(.sticky)
                    .top(.px(0))
                    .height(.dvh(100))
                    .minHeight(.px(0))
                    .isolation(.isolate)
                    .boxSizing(.borderBox)
                    .paddingLeft(.calc(.environment(.safeAreaInsetLeft, fallback: .px(0))))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .fontSize(.rem(0.875))
                    .lineHeight(.rem(1.25))
            }
            W3C.CSS.Rule(brand) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(8))
                    .minHeight(.px(52))
                    .padding(.sides(.px(0), .px(8), .px(0), .px(17)))
                    .marginBottom(.px(6))
                    .position(.relative)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.mark)) {
                $0.display(.inlineFlex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.px(16))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(-0.02))
                    .textDecoration(.none)
                    .borderRadius(.init(radius: .px(8)))
            }
            W3C.CSS.Rule(brand.descendant(W3C.CSS.Selector.class(HTML.Site.Class.mark))) { $0.marginRight(.auto) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.logo)) { $0.flex(.none).display(.block).width(.px(18)).height(.px(18)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.logo).descendant(W3C.CSS.Selector.type("svg"))) {
                $0.display(.block).width(.percent(100)).height(.percent(100))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.icon)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .display(.grid)
                    .placeItems(.center)
                    .position(.relative)
                    .flex(.none)
                    .width(.px(36))
                    .height(.px(36))
                    .borderRadius(.init(radius: .percentage(50)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.icon).descendant(W3C.CSS.Selector.type("svg"))) {
                $0.width(.px(20)).height(.px(20)).strokeWidth(.number(1.7))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.icon).pseudo(.hover)) {
                $0.background(.variable(HTML.Theme.Variable.deep)).color(.variable(HTML.Theme.Variable.ink))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.tip)) {
                $0.position(.absolute)
                    .zIndex(.integer(40))
                    .top(.calc(.sum(.percentage(100), .px(6))))
                    .left(.percent(50))
                    .transform(.translateX(.percentage(-50)))
                    .display(.flex)
                    .alignItems(.center)
                    .gap(.px(8))
                    .padding(.sides(.px(5), .px(6), .px(5), .px(12)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.raised))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                    .fontSize(.rem(0.8125))
                    .lineHeight(.rem(1.25))
                    .fontWeight(.number(500))
                    .whiteSpace(.nowrap)
                    .pointerEvents(.none)
                    .opacity(0)
                    .transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.25)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.tip).pseudo(.not([W3C.CSS.Selector.pseudo(.has([.child(W3C.CSS.Selector.type("kbd"))]))]))) {
                $0.paddingRight(.px(12))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.tip).descendant(W3C.CSS.Selector.type("kbd"))) {
                $0.all(.unset)
                    .padding(.verticalHorizontal(.px(0), .px(7)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.deep))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.rem(0.75))
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.hover(.hover)) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.icon).pseudo(reached).descendant(W3C.CSS.Selector.class(HTML.Site.Class.tip))) { $0.opacity(1) }
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.rows)) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minHeight(.px(0))
                    .overflowY(.auto)
                    .padding(.topHorizontalBottom(.px(0), .px(8), .px(12)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.rows).pseudo(.focusVisible)) {
                $0.outline(.widthStyleColor(.px(2), .solid, .color(.variable(HTML.Theme.Variable.focus))))
                    .outlineOffset(.px(-2))
                    .borderRadius(.init(radius: .px(12)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.group)) { $0.padding(.sides(.px(4), .px(8), .px(12), .px(8))) }
            W3C.CSS.Rule(row) {
                $0.all(.unset)
                    .position(.relative)
                    .boxSizing(.borderBox)
                    .display(.flex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .minHeight(.px(36))
                    .padding(.verticalHorizontal(.px(6), .px(9)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(row.next(row)) { $0.marginTop(.px(4)) }
            W3C.CSS.Rule(row.pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(row.class(HTML.Site.Class.on)) { $0.background(.variable(HTML.Theme.Variable.deep)).fontWeight(.number(500)) }
            W3C.CSS.Rule(row.descendant(W3C.CSS.Selector.type("svg"))) {
                $0.flex(.none).width(.px(18)).height(.px(18)).strokeWidth(.number(1.7))
            }
            W3C.CSS.Rule(row.descendant(W3C.CSS.Selector.type("small"))) {
                $0.display(.block).fontSize(.rem(0.75)).lineHeight(.rem(1)).color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(row.child(W3C.CSS.Selector.type("span"))) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minWidth(.px(0))
                    .display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(8))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(row.descendant(W3C.CSS.Selector.type("kbd"))) {
                $0.all(.unset).color(.variable(HTML.Theme.Variable.soft)).fontSize(.rem(0.75)).opacity(0)
            }
            W3C.CSS.Rule(row.pseudo(reached).descendant(W3C.CSS.Selector.type("kbd"))) { $0.opacity(1) }
            W3C.CSS.Rule(row.class(HTML.Site.Class.trail)) { $0.display(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.foot)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(6))
                    .minHeight(.calc(.sum(.px(54), bottom)))
                    .boxSizing(.borderBox)
                    .padding(.topHorizontalBottom(.px(8), .px(8), .calculation(bottom)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.account)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minWidth(.px(0))
                    .display(.flex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .padding(.sides(.px(5), .px(8), .px(5), .px(5)))
                    .borderRadius(.init(radius: .px(12)))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.account).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.account).child(W3C.CSS.Selector.type("span").pseudo(.nthChild(2)))) { $0.minWidth(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.account).descendant(W3C.CSS.Selector.type("b"))) {
                $0.display(.block)
                    .fontWeight(.number(500))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.account).descendant(W3C.CSS.Selector.type("small"))) {
                $0.display(.block).fontSize(.rem(0.75)).lineHeight(.rem(1)).color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.avatar)) {
                $0.flex(.none)
                    .display(.grid)
                    .placeItems(.center)
                    .width(.px(26))
                    .height(.px(26))
                    .borderRadius(.init(radius: .percentage(50)))
                    .overflow(.hidden)
                    .background(.variable(HTML.Theme.Variable.deep))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.rem(0.75))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.avatar).descendant(W3C.CSS.Selector.type("svg"))) { $0.width(.px(16)).height(.px(16)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.avatar).descendant(W3C.CSS.Selector.type("img"))) {
                $0.width(.percent(100)).height(.percent(100)).objectFit(.cover)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.pill)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .display(.inlineFlex)
                    .alignItems(.center)
                    .justifyContent(.center)
                    .flex(.none)
                    .minHeight(.px(36))
                    .padding(.verticalHorizontal(.px(7), .px(16)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.rem(0.875))
                    .lineHeight(.rem(1.25))
                    .fontWeight(.number(500))
                    .cursor(.pointer)
                    .textDecoration(.none)
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.pill).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.foot).descendant(W3C.CSS.Selector.class(HTML.Site.Class.pill))) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.menu)) {
                $0.inset(.auto)
                    .position(.fixed)
                    .left(.px(8))
                    .bottom(.px(66))
                    .width(.px(244))
                    .maxHeight(.calc(.difference(.dvh(100), .px(90))))
                    .overflowY(.auto)
                    .boxSizing(.borderBox)
                    .margin(.px(0))
                    .padding(.px(8))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(24)))
                    .background(.variable(HTML.Theme.Variable.raised))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                    .fontSize(.rem(0.875))
                    .lineHeight(.rem(1.25))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.menu).pseudo(.popoverOpen)) { $0.display(.grid) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.menu).child(W3C.CSS.Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.out)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .width(.percent(100))
                    .padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.menu).child(W3C.CSS.Selector.type("a")),
                W3C.CSS.Selector.class(HTML.Site.Class.out),
                W3C.CSS.Selector.class(HTML.Site.Class.help).child(W3C.CSS.Selector.type("summary"))
            ) { $0.display(.flex).alignItems(.center).gap(.px(10)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.menu).child(W3C.CSS.Selector.type("a").pseudo(.hover)),
                W3C.CSS.Selector.class(HTML.Site.Class.out).pseudo(.hover),
                W3C.CSS.Selector.class(HTML.Site.Class.help).child(W3C.CSS.Selector.type("summary").pseudo(.hover))
            ) { $0.background(.variable(HTML.Theme.Variable.surface)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.menu).child(W3C.CSS.Selector.type("a")).child(W3C.CSS.Selector.type("svg")),
                W3C.CSS.Selector.class(HTML.Site.Class.out).child(W3C.CSS.Selector.type("svg"))
            ) { $0.width(.px(18)).height(.px(18)).flex(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.menu).descendant(W3C.CSS.Selector.type("form"))) { $0.margin(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.menu).child(W3C.CSS.Selector.type("hr"))) {
                $0.height(.px(1))
                    .margin(.verticalHorizontal(.px(6), .px(4)))
                    .border(.init(width: .px(0)))
                    .background(.variable(HTML.Theme.Variable.line))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.who)) {
                $0.padding(.topHorizontalBottom(.px(6), .px(12), .px(8)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.prefs)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(8))
                    .padding(.topHorizontalBottom(.px(2), .px(4), .px(8)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.themes)) {
                $0.display(.none)
                    .width(.fitContent)
                    .padding(.px(2))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.surface))
            }
            W3C.CSS.Rule(scripted.descendant(W3C.CSS.Selector.class(HTML.Site.Class.themes))) { $0.display(.inlineFlex) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.themes).descendant(W3C.CSS.Selector.type("button"))) {
                $0.display(.grid)
                    .placeItems(.center)
                    .width(.px(28))
                    .height(.px(28))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.none)
                    .color(.variable(HTML.Theme.Variable.soft))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.themes).descendant(W3C.CSS.Selector.type("button").attribute("aria-pressed", .equal, "true"))) {
                $0.background(.variable(HTML.Theme.Variable.page)).color(.variable(HTML.Theme.Variable.ink))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.help).child(W3C.CSS.Selector.type("summary"))) {
                $0.padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .cursor(.pointer)
                    .listStyle(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.help).child(W3C.CSS.Selector.type("summary").pseudo(W3C.CSS.Selector.Pseudo.Element.webkitDetailsMarker))) { $0.display(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.help).child(W3C.CSS.Selector.type("summary")).child(W3C.CSS.Selector.type("span"))) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .auto))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sub)) {
                $0.position(.fixed)
                    .left(.px(258))
                    .bottom(.px(66))
                    .width(.px(244))
                    .boxSizing(.borderBox)
                    .display(.grid)
                    .padding(.px(8))
                    .borderRadius(.init(radius: .px(24)))
                    .background(.variable(HTML.Theme.Variable.raised))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sub).child(W3C.CSS.Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sub).child(W3C.CSS.Selector.type("a").pseudo(.hover))) { $0.background(.variable(HTML.Theme.Variable.surface)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.scrim)) { $0.all(.unset).display(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.page)) {
                $0.minWidth(.px(0)).display(.flex).flexDirection(.column)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.bar)) { $0.display(.none) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.main),
                W3C.CSS.Selector.class(HTML.Site.Class.footer)
            ) {
                $0.boxSizing(.borderBox)
                    .width(.percent(100))
                    .maxWidth(.rem(text))
                    .marginInline(.auto)
                    .paddingInline(.uniform(.px(24)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.wide)) { $0.maxWidth(.rem(wide)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.main)) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .auto))
                    .paddingTop(.px(40))
                    .paddingBottom(.px(64))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.footer)) {
                $0.paddingTop(.px(20))
                    .paddingBottom(.px(20))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(13))
                    .lineHeight(.px(20))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.footer).descendant(W3C.CSS.Selector.type("p"))) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.double(.px(4), .px(18)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .px(4)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.footer).descendant(W3C.CSS.Selector.type("a"))) {
                $0.color(.global(.inherit)).textDecoration(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.footer).descendant(W3C.CSS.Selector.type("a").pseudo(.hover))) {
                $0.color(.variable(HTML.Theme.Variable.ink))
            }
            W3C.CSS.Rule(
                root.pseudo(.not([scripted])).descendant(W3C.CSS.Selector.pseudo(.`is`([W3C.CSS.Selector.class(HTML.Site.Class.burger), toggle])))
            ) { $0.display(.none).important() }
            W3C.CSS.Rule(root.pseudo(.not([scripted])).descendant(W3C.CSS.Selector.class(HTML.Site.Class.side))) {
                $0.position(.`static`).transform(.none).visibility(.visible).height(.auto)
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.pointer(.coarse)) {
                W3C.CSS.Rule(
                    W3C.CSS.Selector.class(HTML.Site.Class.shell).descendant(W3C.CSS.Selector.pseudo(.`is`([W3C.CSS.Selector.class(HTML.Site.Class.pill), row]))),
                    W3C.CSS.Selector.class(HTML.Site.Class.menu).child(W3C.CSS.Selector.type("a")),
                    W3C.CSS.Selector.class(HTML.Site.Class.out)
                ) { $0.minHeight(.px(44)).boxSizing(.borderBox) }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.icon)) { $0.width(.px(44)).height(.px(44)) }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.themes).descendant(W3C.CSS.Selector.type("button"))) { $0.minWidth(.px(44)).minHeight(.px(44)) }
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.forcedColors(.active)) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.pill)) { $0.border(.init(width: .px(1), style: .solid)) }
                W3C.CSS.Rule(row.class(HTML.Site.Class.on)) {
                    $0.outline(.widthStyleColor(.px(2), .solid, .color(.system(.highlight)))).outlineOffset(.px(-2))
                }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let railed = W3C.CSS.Stylesheet {
            W3C.CSS.Rule.media(W3C.CSS.Media.minWidth(.px(narrow + 1))) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.shell).child(W3C.CSS.Selector.class(HTML.Site.Class.side))) {
                    $0.width(.calc(.sum(.px(side), .environment(.safeAreaInsetLeft, fallback: .px(0)))))
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.opening).descendant(W3C.CSS.Selector.class(HTML.Site.Class.side))) {
                    $0.animation(.single(.init(name: "site-reveal", duration: .ms(280), timingFunction: .init(.variable(HTML.Site.Frame.Variable.ease)))))
                }
                W3C.CSS.Rule(collapsed(W3C.CSS.Selector.class(HTML.Site.Class.shell))) {
                    $0.set(HTML.Site.Frame.Variable.side, .calculation(.sum(.px(rail), .environment(.safeAreaInsetLeft, fallback: .px(0)))))
                }
                W3C.CSS.Rule(collapsed(W3C.CSS.Selector.class(HTML.Site.Class.side))) {
                    $0.overflow(.visible).zIndex(.integer(30)).background(.variable(HTML.Theme.Variable.page)).width(.auto)
                }
                W3C.CSS.Rule(
                    collapsed(brand.descendant(W3C.CSS.Selector.class(HTML.Site.Class.word))),
                    collapsed(brand.descendant(W3C.CSS.Selector.attribute("data-site-search"))),
                    collapsed(W3C.CSS.Selector.class(HTML.Site.Class.foot).descendant(W3C.CSS.Selector.class(HTML.Site.Class.pill))),
                    collapsed(W3C.CSS.Selector.class(HTML.Site.Class.account).child(W3C.CSS.Selector.type("span").pseudo(.nthChild(2))))
                ) { $0.display(.none) }
                W3C.CSS.Rule(collapsed(brand.descendant(toggle))) {
                    $0.position(.absolute).inset(.px(8)).background(.variable(HTML.Theme.Variable.surface))
                }
                W3C.CSS.Rule(collapsed(brand.pseudo(.has([.descendant(W3C.CSS.Selector.class(HTML.Site.Class.logo))])).descendant(toggle))) { $0.opacity(0) }
                W3C.CSS.Rule(
                    collapsed(brand.hover.descendant(toggle)),
                    collapsed(brand.descendant(toggle.focusVisible))
                ) { $0.opacity(1) }
                W3C.CSS.Rule(collapsed(brand.descendant(W3C.CSS.Selector.class(HTML.Site.Class.logo)))) {
                    $0.transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.15)))
                }
                W3C.CSS.Rule(
                    collapsed(brand.hover.descendant(W3C.CSS.Selector.class(HTML.Site.Class.logo))),
                    collapsed(brand.pseudo(.has([.descendant(toggle.focusVisible)])).descendant(W3C.CSS.Selector.class(HTML.Site.Class.logo)))
                ) { $0.opacity(0) }
                W3C.CSS.Rule(collapsed(W3C.CSS.Selector.class(HTML.Site.Class.rows))) { $0.overflow(.visible) }
                W3C.CSS.Rule(collapsed(row)) { $0.width(.px(36)).color(.variable(HTML.Theme.Variable.ink)) }
                W3C.CSS.Rule(collapsed(row.class(HTML.Site.Class.trail))) { $0.display(.flex) }
                W3C.CSS.Rule(
                    collapsed(row.child(W3C.CSS.Selector.type("span"))),
                    collapsed(brand.descendant(W3C.CSS.Selector.class(HTML.Site.Class.tip)))
                ) {
                    $0.position(.absolute)
                        .zIndex(.integer(40))
                        .top(.percent(50))
                        .left(.calc(.sum(.percentage(100), .px(6))))
                        .transform(.translateY(.percentage(-50)))
                        .display(.flex)
                        .alignItems(.center)
                        .gap(.px(8))
                        .padding(.verticalHorizontal(.px(5), .px(12)))
                        .borderRadius(.init(radius: .px(999)))
                        .background(.variable(HTML.Theme.Variable.raised))
                        .color(.variable(HTML.Theme.Variable.ink))
                        .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                        .fontSize(.rem(0.8125))
                        .lineHeight(.rem(1.25))
                        .fontWeight(.number(500))
                        .whiteSpace(.nowrap)
                        .pointerEvents(.none)
                        .opacity(0)
                        .transition(.none)
                        .overflow(.visible)
                }
                W3C.CSS.Rule(collapsed(row.pseudo(reached).child(W3C.CSS.Selector.type("span")))) {
                    $0.opacity(1)
                        .transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.15)))
                }
                W3C.CSS.Rule(collapsed(brand.descendant(W3C.CSS.Selector.class(HTML.Site.Class.icon).pseudo(reached)).descendant(W3C.CSS.Selector.class(HTML.Site.Class.tip)))) {
                    $0.transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.15)))
                }
                W3C.CSS.Rule(collapsed(row.child(W3C.CSS.Selector.type("span")).descendant(W3C.CSS.Selector.type("kbd")))) {
                    $0.all(.unset)
                        .opacity(1)
                        .marginRight(.px(-6))
                        .padding(.verticalHorizontal(.px(0), .px(7)))
                        .borderRadius(.init(radius: .px(999)))
                        .background(.variable(HTML.Theme.Variable.deep))
                        .color(.variable(HTML.Theme.Variable.soft))
                        .fontSize(.rem(0.75))
                }
                W3C.CSS.Rule(collapsed(W3C.CSS.Selector.class(HTML.Site.Class.account))) { $0.flex(.none).paddingRight(.px(5)) }
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.hover(.none).and(W3C.CSS.Media.minWidth(.px(narrow + 1)))) {
                W3C.CSS.Rule(collapsed(brand.descendant(toggle))) { $0.opacity(1) }
                W3C.CSS.Rule(collapsed(brand.descendant(W3C.CSS.Selector.class(HTML.Site.Class.mark)))) { $0.visibility(.hidden) }
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.pointer(.coarse).and(W3C.CSS.Media.minWidth(.px(narrow + 1)))) {
                W3C.CSS.Rule(collapsed(brand.descendant(toggle))) { $0.inset(.px(4)) }
            }
            W3C.CSS.Rule.keyframes("site-reveal") {
                W3C.CSS.Rule.keyframe(.from) { $0.clipPath(.custom("inset(0 208px 0 0)")) }
                W3C.CSS.Rule.keyframe(.to) { $0.clipPath(.custom("inset(0 0 0 0)")) }
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.prefersReducedMotion()) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.opening).descendant(W3C.CSS.Selector.class(HTML.Site.Class.side))) { $0.animation(.none) }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let drawn = W3C.CSS.Stylesheet {
            W3C.CSS.Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.shell)) {
                    $0.gridTemplateColumns(.tracks([.minMax(.px(0), .fr(1))]))
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.side)) { $0.position(.`static`).height(.auto) }
                W3C.CSS.Rule(brand) { $0.paddingLeft(.px(18)) }
                W3C.CSS.Rule(scripted.descendant(W3C.CSS.Selector.class(HTML.Site.Class.shell)).descendant(W3C.CSS.Selector.class(HTML.Site.Class.side))) {
                    $0.position(.fixed)
                        .zIndex(.integer(30))
                        .inset(.sides(top: .from(.px(0)), right: .auto, bottom: .auto, left: .from(.px(0))))
                        .width(.calc(.minimum([.px(300), .vw(84)])))
                        .height(.dvh(100))
                        .boxSizing(.borderBox)
                        .transform(.translateX(.percentage(-102)))
                        .visibility(.hidden)
                        .transition(.list(eased("transform", .s(0.25)), W3C.CSS.Transition(property: .custom("visibility"), duration: .s(0.25))))
                }
                W3C.CSS.Rule(scripted.descendant(W3C.CSS.Selector.class(HTML.Site.Class.shell).class(HTML.Site.Class.sided)).descendant(W3C.CSS.Selector.class(HTML.Site.Class.side))) {
                    $0.transform(.none)
                        .visibility(.visible)
                        .transition(.list(eased("transform", .s(0.25)), W3C.CSS.Transition(property: .custom("visibility"), duration: .s(0))))
                        .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.shell).class(HTML.Site.Class.sided).descendant(W3C.CSS.Selector.class(HTML.Site.Class.scrim))) {
                    $0.display(.block)
                        .position(.fixed)
                        .inset(.px(0))
                        .zIndex(.integer(29))
                        .background(.rgba(0, 0, 0, 0.3))
                }
                W3C.CSS.Rule(scripted.descendant(W3C.CSS.Selector.class(HTML.Site.Class.bar))) {
                    $0.display(.grid)
                        .gridTemplateColumns(.tracks([.px(44), .minMax(.px(0), .fr(1)), .minMax(.px(44), .auto)]))
                        .gap(.px(8))
                        .alignItems(.center)
                        .minHeight(.px(60))
                        .padding(.verticalHorizontal(.px(8), .px(14)))
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.bar).descendant(W3C.CSS.Selector.class(HTML.Site.Class.mark))) { $0.justifySelf(.center) }
                W3C.CSS.Rule(
                    W3C.CSS.Selector.class(HTML.Site.Class.bar).child(
                        W3C.CSS.Selector.pseudo(.lastChild).pseudo(.not([W3C.CSS.Selector.class(HTML.Site.Class.mark), W3C.CSS.Selector.class(HTML.Site.Class.burger)]))
                    )
                ) { $0.justifySelf(.end).margin(.px(0)) }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.bar).descendant(W3C.CSS.Selector.class(HTML.Site.Class.burger))) {
                    $0.margin(.px(0)).width(.px(44)).height(.px(44))
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.bar).descendant(W3C.CSS.Selector.class(HTML.Site.Class.burger)).descendant(W3C.CSS.Selector.type("svg"))) {
                    $0.width(.px(22)).height(.px(22))
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sub)) {
                    $0.position(.`static`)
                        .width(.auto)
                        .padding(.sides(.px(0), .px(0), .px(0), .px(28)))
                        .boxShadow(.none)
                        .background(.none)
                }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.help).attribute("open").child(W3C.CSS.Selector.type("summary")).child(W3C.CSS.Selector.type("svg").pseudo(.lastChild))) {
                    $0.transform(.rotate(.deg(90)))
                }
                W3C.CSS.Rule(
                    W3C.CSS.Selector.class(HTML.Site.Class.main),
                    W3C.CSS.Selector.class(HTML.Site.Class.footer)
                ) { $0.paddingInline(.uniform(.px(20))) }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.main)) { $0.paddingTop(.px(12)) }
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.prefersReducedMotion()) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.side)) { $0.transition(.none).important() }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let finder = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.finder)) {
                $0.padding(.px(0))
                    .border(.init(width: .px(0)))
                    .width(.calc(.difference(.percentage(100), .px(32))))
                    .maxWidth(.px(600))
                    .maxHeight(.vh(76))
                    .margin(.topHorizontalBottom(.vh(12), .auto, .auto))
                    .borderRadius(.init(radius: .px(24)))
                    .background(.variable(HTML.Theme.Variable.page))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                    .overflow(.hidden)
                    .flexDirection(.column)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.finder).attribute("open")) {
                $0.display(.flex)
                    .animation(.single(.init(name: "site-found", duration: .s(0.18), timingFunction: .variable(HTML.Site.Frame.Variable.ease))))
            }
            W3C.CSS.Rule.keyframes("site-found") {
                W3C.CSS.Rule.keyframe(.from) { $0.opacity(0).transform(.compound([.scale(sx: 0.98)])) }
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.finder).pseudo(W3C.CSS.Selector.Pseudo.Element.backdrop)) {
                $0.background(.rgba(0, 0, 0, 0.25))
                    .webkit(W3C.CSS.BackdropFilter.filter(.blur(.px(2))))
                    .backdropFilter(.filter(.blur(.px(2))))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhead)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(12))
                    .margin(.px(0))
                    .padding(.sides(.px(16), .px(16), .px(4), .px(24)))
                    .color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhead).child(W3C.CSS.Selector.type("svg"))) { $0.flex(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhead).descendant(W3C.CSS.Selector.type("input"))) {
                $0.all(.unset)
                    .flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minWidth(.px(0))
                    .height(.px(48))
                    .fontSize(.px(16))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textOverflow(.ellipsis)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhead).descendant(W3C.CSS.Selector.type("input").pseudo(W3C.CSS.Selector.Pseudo.Element.placeholder))) {
                $0.color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhead).descendant(W3C.CSS.Selector.type("input").pseudo(W3C.CSS.Selector.Pseudo.Element.webkitSearchCancelButton))) {
                $0.display(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fclose)) {
                $0.display(.grid)
                    .placeItems(.center)
                    .width(.px(32))
                    .height(.px(32))
                    .flex(.none)
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .percentage(50)))
                    .background(.none)
                    .color(.variable(HTML.Theme.Variable.soft))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fclose).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.surface)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fbody)) { $0.overflowY(.auto).padding(.topHorizontalBottom(.px(8), .px(16), .px(16))) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhd)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .margin(.px(0))
                    .padding(.topHorizontalBottom(.px(4), .px(8), .px(0)))
                    .fontSize(.px(12))
                    .fontWeight(.number(600))
                    .color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.frecent).attribute("hidden")) { $0.display(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhd).child(W3C.CSS.Selector.type("p"))) { $0.margin(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fhd).child(W3C.CSS.Selector.type("a"))) {
                $0.display(.inlineFlex)
                    .alignItems(.center)
                    .gap(.px(2))
                    .fontWeight(.number(500))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.underline)
                    .textUnderlineOffset(.px(2))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fpills).next(W3C.CSS.Selector.class(HTML.Site.Class.fhd))) { $0.marginTop(.px(20)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fpills)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.px(8))
                    .listStyle(.none)
                    .margin(.topHorizontalBottom(.px(8), .px(0), .px(0)))
                    .padding(.verticalHorizontal(.px(0), .px(8)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fpill)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(8))
                    .minHeight(.px(32))
                    .boxSizing(.borderBox)
                    .padding(.verticalHorizontal(.px(0), .px(12)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
                    .fontSize(.px(13))
                    .fontWeight(.number(500))
                    .transition(eased("background-color", .s(0.15)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fpill).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fart)) {
                $0.display(.inlineGrid)
                    .placeItems(.center)
                    .width(.px(36))
                    .height(.px(36))
                    .flex(.none)
                    .borderRadius(.init(radius: .px(10)))
                    .background(.variable(HTML.Theme.Variable.deep))
                    .color(.variable(HTML.Theme.Variable.ink))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(12))
                    .borderRadius(.init(radius: .px(12)))
                    .padding(.px(8))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.ftext)) {
                $0.display(.grid)
                    .minWidth(.px(0))
                    .flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fkind)) {
                $0.flex(.none)
                    .fontSize(.px(12))
                    .color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).descendant(W3C.CSS.Selector.type("b"))) {
                $0.fontSize(.px(14))
                    .fontWeight(.number(500))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).descendant(W3C.CSS.Selector.type("b")).descendant(W3C.CSS.Selector.type("strong"))) { $0.fontWeight(.number(700)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).descendant(W3C.CSS.Selector.type("small"))) {
                $0.fontSize(.px(13))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).attribute("aria-selected", .equal, "true")) {
                $0.background(.variable(HTML.Theme.Variable.ink)).color(.variable(HTML.Theme.Variable.onInk))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).attribute("aria-selected", .equal, "true").descendant(W3C.CSS.Selector.type("small"))) {
                $0.color(.variable(HTML.Theme.Variable.onInk))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).attribute("aria-selected", .equal, "true").descendant(W3C.CSS.Selector.class(HTML.Site.Class.fkind))) {
                $0.color(.variable(HTML.Theme.Variable.onInk))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fopt).attribute("aria-selected", .equal, "true").descendant(W3C.CSS.Selector.class(HTML.Site.Class.fart))) {
                $0.background(.variable(HTML.Theme.Variable.page))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fnone)) {
                $0.margin(.px(0))
                    .padding(.verticalHorizontal(.px(12), .px(8)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(14))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fline)) {
                $0.margin(.px(0))
                    .padding(.verticalHorizontal(.px(4), .px(8)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(14))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fkeys)) {
                $0.display(.flex)
                    .gap(.px(16))
                    .padding(.verticalHorizontal(.px(10), .px(20)))
                    .borderTop(.init(width: .px(1), style: .solid, color: .variable(HTML.Theme.Variable.line)))
                    .fontSize(.px(12))
                    .color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.finder)) { $0.marginTop(.vh(8)) }
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.fkeys)) { $0.display(.none) }
            }
        }

        public static let settings = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.settings)) { $0.display(.grid).gap(.px(16)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sethead).child(W3C.CSS.Selector.type("h1"))) { $0.margin(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.sethead).child(W3C.CSS.Selector.type("p"))) {
                $0.margin(.topHorizontalBottom(.px(6), .px(0), .px(0))).color(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setting)) {
                $0.display(.grid)
                    .gap(.px(12))
                    .justifyItems(.start)
                    .padding(.px(20))
                    .borderRadius(.init(radius: .px(16)))
                    .background(.variable(HTML.Theme.Variable.surface))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setting).child(W3C.CSS.Selector.type("h2"))) { $0.margin(.px(0)).fontSize(.px(16)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setting).child(W3C.CSS.Selector.type("p"))) { $0.margin(.px(0)).color(.variable(HTML.Theme.Variable.soft)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setrow)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .flexWrap(.wrap)
                    .gap(.px(12))
                    .justifySelf(.stretch)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setrow).descendant(W3C.CSS.Selector.class(HTML.Site.Class.themes))) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setgo)) {
                $0.display(.inlineFlex)
                    .alignItems(.center)
                    .minHeight(.px(36))
                    .boxSizing(.borderBox)
                    .padding(.verticalHorizontal(.px(0), .px(14)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.page))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
                    .fontSize(.px(14))
                    .fontWeight(.number(500))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.setgo).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.deep)) }
        }
    }

    extension HTML.Site.Frame.Sheet {
        static let ready = W3C.CSS.Selector.class(HTML.Site.Class.scroller).attribute("data-ready")
        static let grid = W3C.CSS.Selector.class(HTML.Site.Class.scroller).class(HTML.Site.Class.grid)
        static let gridTrack = grid.descendant(W3C.CSS.Selector.class(HTML.Site.Class.track))
        static let gridRows = grid.descendant(W3C.CSS.Selector.class(HTML.Site.Class.track).pseudo(.has([.child(W3C.CSS.Selector.type("li").pseudo(.nthChild(5)))])))

        public static let scrolled = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.scroller)) {
                $0.display(.grid)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.scroller).descendant(W3C.CSS.Selector.class(HTML.Site.Class.track))) {
                $0.listStyle(.none)
                    .margin(.verticalHorizontal(.px(0), .calculation(.product(.number(-1), .variable(HTML.Site.Frame.Variable.bleed, fallback: .length(.px(0)))))))
                    .padding(.topHorizontalBottom(.px(0), .variable(HTML.Site.Frame.Variable.bleed, fallback: .px(0)), .px(4)))
                    .scrollPaddingInline(.length(.variable(HTML.Site.Frame.Variable.bleed, fallback: .px(0))))
                    .display(.grid)
                    .gridAutoFlow(.column)
                    .gridAutoColumns(.calc(.variable(HTML.Site.Frame.Variable.column, fallback: .minimum([.px(560), .percentage(88)]))))
                    .gap(.px(16))
                    .overflowX(.auto)
                    .overscrollBehaviorX(.contain)
                    .scrollSnapType(.xMandatory)
                    .scrollbarWidth(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.scroller).descendant(W3C.CSS.Selector.class(HTML.Site.Class.track).pseudo(W3C.CSS.Selector.Pseudo.Element.webkitScrollbar))) {
                $0.display(.none)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.scroller).descendant(W3C.CSS.Selector.class(HTML.Site.Class.track)).child(W3C.CSS.Selector.type("li"))) {
                $0.scrollSnapAlign(.start)
                    .minWidth(.px(0))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.arrows)) {
                $0.display(.none)
                    .justifySelf(.end)
                    .gap(.px(8))
                    .marginBottom(.px(12))
            }
            W3C.CSS.Rule(ready.descendant(W3C.CSS.Selector.class(HTML.Site.Class.arrows))) { $0.display(.flex) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.scroller).class(HTML.Site.Class.still).descendant(W3C.CSS.Selector.class(HTML.Site.Class.arrows))) { $0.display(.none) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.round)) {
                $0.display(.grid)
                    .placeItems(.center)
                    .width(.px(36))
                    .height(.px(36))
                    .padding(.px(0))
                    .border(.init(width: .px(0), style: W3C.CSS.LineStyle.none, color: .currentColor))
                    .borderRadius(.init(radius: .percentage(50)))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .cursor(.pointer)
                    .transition(eased("background-color", .s(0.15)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.round).pseudo(.hover)) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.round).pseudo(.disabled)) {
                $0.opacity(0.4)
                    .cursor(.`default`)
                    .background(.variable(HTML.Theme.Variable.surface))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.dots)) {
                $0.display(.none)
                    .justifyContent(.center)
                    .gap(.px(8))
                    .marginTop(.px(16))
            }
            W3C.CSS.Rule(ready.descendant(W3C.CSS.Selector.class(HTML.Site.Class.dots))) { $0.display(.flex) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.dots).descendant(W3C.CSS.Selector.type("span"))) {
                $0.width(.px(8))
                    .height(.px(8))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(HTML.Theme.Variable.deep))
                    .cursor(.pointer)
                    .transition(
                        .list(
                            W3C.CSS.Transition(property: .custom("width"), duration: .s(0.45), timingFunction: .init(.cubicBezier(0.32, 0.72, 0, 1))),
                            W3C.CSS.Transition(property: .custom("background-color"), duration: .s(0.45), timingFunction: .init(.cubicBezier(0.32, 0.72, 0, 1)))
                        )
                    )
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.dots).descendant(W3C.CSS.Selector.type("span").class(HTML.Site.Class.on))) {
                $0.width(.px(24))
                    .background(.variable(HTML.Theme.Variable.soft))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.headed)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(12))
                    .marginBottom(.px(16))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.headed).child(W3C.CSS.Selector.type("h2"))) { $0.margin(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.headed).descendant(W3C.CSS.Selector.class(HTML.Site.Class.arrows))) { $0.marginBottom(.px(0)) }
            W3C.CSS.Rule(grid.descendant(W3C.CSS.Selector.class(HTML.Site.Class.headed))) { $0.marginBottom(.px(24)) }
            W3C.CSS.Rule(grid.descendant(W3C.CSS.Selector.class(HTML.Site.Class.dots))) { $0.marginTop(.px(24)) }
            W3C.CSS.Rule(gridTrack) { $0.gridAutoColumns(.calc(.variable(HTML.Site.Frame.Variable.column, fallback: .percentage(82)))) }
            W3C.CSS.Rule(gridTrack.child(W3C.CSS.Selector.type("li"))) { $0.display(.grid) }
            W3C.CSS.Rule.media(W3C.CSS.Media.minWidth(.px(721))) {
                W3C.CSS.Rule(gridTrack) { $0.gridAutoColumns(.calc(.quotient(.difference(.percentage(100), .px(16)), .number(2)))) }
                W3C.CSS.Rule(gridRows) { $0.gridTemplateRows(.repeat(2, [.auto])).rowGap(.px(32)) }
                W3C.CSS.Rule(gridRows.child(W3C.CSS.Selector.type("li"))) { $0.scrollSnapAlign(.none) }
                W3C.CSS.Rule(gridRows.child(W3C.CSS.Selector.type("li").pseudo(.nthChild(.init(step: 4, offset: 1))))) { $0.scrollSnapAlign(.start) }
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.minWidth(.px(1024))) {
                W3C.CSS.Rule(gridTrack, gridRows) {
                    $0.margin(.px(0))
                        .padding(.px(0))
                        .overflow(.visible)
                        .gridAutoFlow(.row)
                        .gridTemplateColumns(.repeat(3, [.minMax(.px(0), .fr(1))]))
                        .gridTemplateRows(.none)
                        .gap(.double(.px(32), .px(16)))
                }
                W3C.CSS.Rule(
                    grid.attribute("data-ready").descendant(W3C.CSS.Selector.class(HTML.Site.Class.arrows)),
                    grid.attribute("data-ready").descendant(W3C.CSS.Selector.class(HTML.Site.Class.dots))
                ) { $0.display(.none) }
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.slide)) {
                $0.position(.relative)
                    .flex(.custom(grow: 0, shrink: 0, basis: .percentage(88)))
                    .maxWidth(.rem(36))
                    .minWidth(.px(0))
                    .margin(.px(0))
                    .scrollSnapAlign(.start)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.slide).descendant(W3C.CSS.Selector.type("figcaption"))) {
                $0.display(.flex)
                    .alignItems(.center)
                    .minHeight(.px(32))
                    .paddingRight(.px(40))
                    .fontSize(.px(13))
                    .fontWeight(.number(500))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .px(6)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.slide).descendant(W3C.CSS.Selector.class(HTML.Site.Class.snippet))) {
                $0.position(.static)
                    .margin(.px(0))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.slide).descendant(W3C.CSS.Selector.class(HTML.Site.Class.copy))) {
                $0.top(.px(0))
                    .right(.px(0))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.slide).descendant(W3C.CSS.Selector.class(HTML.Site.Class.code))) {
                $0.padding(.sides(.rem(1), .rem(1.25), .rem(1), .rem(1.25)))
            }
        }
    }
#endif
