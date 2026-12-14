#if Site
    public import CSS
    public import HTML_CSS

    extension HTML.Site.Frame {
        public enum Sheet {}
    }

    extension HTML.Site.Frame.Sheet {
        typealias Selector = W3C.CSS.Selector
        typealias Rule = W3C.CSS.Rule
        typealias Class = HTML.Site.Class
        typealias Variable = HTML.Theme.Variable

        public static let side = 260.0
        public static let rail = 52.0
        public static let text = 46.0
        public static let wide = 72.0
        public static let narrow = 760.0

        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            HTML.Site.Sheet.text(theme, adding: [shell, railed, drawn, finder, settings, scrolled] + more)
        }

        static let plain = text(.plain)

        static let root = Selector.pseudo(.root)
        static let scripted = Selector.class("js")
        static func collapsed(_ selector: Selector) -> Selector {
            Selector.class(Class.sideless).descendant(selector)
        }
        static let reached = Selector.Pseudo.Class.is([.pseudo(.hover), .pseudo(.focusVisible)])
        static let brand = Selector.class(Class.brand)
        static let toggle = Selector.attribute("data-site-side")
        static let row = Selector.class(Class.row)
        static let dark = Selector.attribute("data-theme", .equal, "dark")
        static let light = Selector.attribute("data-theme", .equal, "light")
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
            Rule(root) {
                $0.set(HTML.Site.Frame.Variable.pop, shadow(0.1, 0.22))
                    .set(HTML.Site.Frame.Variable.ease, .cubicBezier(0.4, 0, 0.2, 1))
            }
            Rule.media(W3C.CSS.Media.prefersColorScheme(.dark)) {
                Rule(root.pseudo(.not([light]))) { $0.set(HTML.Site.Frame.Variable.pop, shadow(0.5, 0.8)) }
            }
            Rule(root.attribute("data-theme", .equal, "dark")) { $0.set(HTML.Site.Frame.Variable.pop, shadow(0.5, 0.8)) }
            Rule(Selector.class(Class.shell)) {
                $0.set(HTML.Site.Frame.Variable.side, .calculation(.sum(.px(side), .environment(.safeAreaInsetLeft, fallback: .px(0)))))
                    .display(.grid)
                    .gridTemplateColumns(.tracks([.length(.variable(HTML.Site.Frame.Variable.side)), .minMax(.px(0), .fr(1))]))
                    .minHeight(.dvh(100))
                    .transition(eased("grid-template-columns", .s(0.28)))
            }
            Rule(
                root.pseudo(.not([Selector.class(Class.settled)])).descendant(Selector.class(Class.shell)),
                root.pseudo(.not([Selector.class(Class.settled)])).descendant(Selector.class(Class.shell)).descendant(Selector.universal)
            ) { $0.transition(.none).important().animation(.none).important() }
            Rule(
                Selector.class(Class.shell).descendant(Selector.type("button")),
                Selector.class(Class.shell).descendant(Selector.type("textarea"))
            ) { $0.font(.global(.inherit)) }
            Rule(
                Selector.class(Class.shell).descendant(Selector.pseudo(.`is`([Selector.type("button"), Selector.type("a"), Selector.type("summary")])).pseudo(.focusVisible))
            ) {
                $0.outline(.widthStyleColor(.px(2), .solid, .color(.variable(Variable.focus))))
                    .outlineOffset(.px(2))
            }
            Rule(
                Selector.class(Class.shell).descendant(Selector.pseudo(.`is`([Selector.type("button"), Selector.type("summary")])).pseudo(.active))
            ) { $0.opacity(0.7) }
            Rule(Selector.class(Class.side)) {
                $0.display(.flex)
                    .flexDirection(.column)
                    .position(.sticky)
                    .top(.px(0))
                    .height(.dvh(100))
                    .minHeight(.px(0))
                    .isolation(.isolate)
                    .boxSizing(.borderBox)
                    .paddingLeft(.calc(.environment(.safeAreaInsetLeft, fallback: .px(0))))
                    .background(.variable(Variable.surface))
                    .fontSize(.rem(0.875))
                    .lineHeight(.rem(1.25))
            }
            Rule(brand) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(8))
                    .minHeight(.px(52))
                    .padding(.sides(.px(0), .px(8), .px(0), .px(17)))
                    .marginBottom(.px(6))
                    .position(.relative)
            }
            Rule(Selector.class(Class.mark)) {
                $0.display(.inlineFlex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .color(.variable(Variable.ink))
                    .fontSize(.px(16))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(-0.02))
                    .textDecoration(.none)
                    .borderRadius(.init(radius: .px(8)))
            }
            Rule(brand.descendant(Selector.class(Class.mark))) { $0.marginRight(.auto) }
            Rule(Selector.class(Class.logo)) { $0.flex(.none).display(.block).width(.px(18)).height(.px(18)) }
            Rule(Selector.class(Class.logo).descendant(Selector.type("svg"))) {
                $0.display(.block).width(.percent(100)).height(.percent(100))
            }
            Rule(Selector.class(Class.icon)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .display(.grid)
                    .placeItems(.center)
                    .position(.relative)
                    .flex(.none)
                    .width(.px(36))
                    .height(.px(36))
                    .borderRadius(.init(radius: .percentage(50)))
                    .color(.variable(Variable.soft))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.icon).descendant(Selector.type("svg"))) {
                $0.width(.px(20)).height(.px(20)).strokeWidth(.number(1.7))
            }
            Rule(Selector.class(Class.icon).pseudo(.hover)) {
                $0.background(.variable(Variable.deep)).color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.tip)) {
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
                    .background(.variable(Variable.raised))
                    .color(.variable(Variable.ink))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                    .fontSize(.rem(0.8125))
                    .lineHeight(.rem(1.25))
                    .fontWeight(.number(500))
                    .whiteSpace(.nowrap)
                    .pointerEvents(.none)
                    .opacity(0)
                    .transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.25)))
            }
            Rule(Selector.class(Class.tip).pseudo(.not([Selector.pseudo(.has([.child(Selector.type("kbd"))]))]))) {
                $0.paddingRight(.px(12))
            }
            Rule(Selector.class(Class.tip).descendant(Selector.type("kbd"))) {
                $0.all(.unset)
                    .padding(.verticalHorizontal(.px(0), .px(7)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.deep))
                    .color(.variable(Variable.ink))
                    .fontSize(.rem(0.75))
            }
            Rule.media(W3C.CSS.Media.hover(.hover)) {
                Rule(Selector.class(Class.icon).pseudo(reached).descendant(Selector.class(Class.tip))) { $0.opacity(1) }
            }
            Rule(Selector.class(Class.rows)) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minHeight(.px(0))
                    .overflowY(.auto)
                    .padding(.topHorizontalBottom(.px(0), .px(8), .px(12)))
            }
            Rule(Selector.class(Class.rows).pseudo(.focusVisible)) {
                $0.outline(.widthStyleColor(.px(2), .solid, .color(.variable(Variable.focus))))
                    .outlineOffset(.px(-2))
                    .borderRadius(.init(radius: .px(12)))
            }
            Rule(Selector.class(Class.group)) { $0.padding(.sides(.px(4), .px(8), .px(12), .px(8))) }
            Rule(row) {
                $0.all(.unset)
                    .position(.relative)
                    .boxSizing(.borderBox)
                    .display(.flex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .minHeight(.px(36))
                    .padding(.verticalHorizontal(.px(6), .px(9)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(Variable.ink))
                    .cursor(.pointer)
            }
            Rule(row.next(row)) { $0.marginTop(.px(4)) }
            Rule(row.pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
            Rule(row.class(Class.on)) { $0.background(.variable(Variable.deep)).fontWeight(.number(500)) }
            Rule(row.descendant(Selector.type("svg"))) {
                $0.flex(.none).width(.px(18)).height(.px(18)).strokeWidth(.number(1.7))
            }
            Rule(row.descendant(Selector.type("small"))) {
                $0.display(.block).fontSize(.rem(0.75)).lineHeight(.rem(1)).color(.variable(Variable.soft))
            }
            Rule(row.child(Selector.type("span"))) {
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
            Rule(row.descendant(Selector.type("kbd"))) {
                $0.all(.unset).color(.variable(Variable.soft)).fontSize(.rem(0.75)).opacity(0)
            }
            Rule(row.pseudo(reached).descendant(Selector.type("kbd"))) { $0.opacity(1) }
            Rule(row.class(Class.trail)) { $0.display(.none) }
            Rule(Selector.class(Class.foot)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(6))
                    .minHeight(.calc(.sum(.px(54), bottom)))
                    .boxSizing(.borderBox)
                    .padding(.topHorizontalBottom(.px(8), .px(8), .calculation(bottom)))
            }
            Rule(Selector.class(Class.account)) {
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
            Rule(Selector.class(Class.account).pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.account).child(Selector.type("span").pseudo(.nthChild(2)))) { $0.minWidth(.px(0)) }
            Rule(Selector.class(Class.account).descendant(Selector.type("b"))) {
                $0.display(.block)
                    .fontWeight(.number(500))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.account).descendant(Selector.type("small"))) {
                $0.display(.block).fontSize(.rem(0.75)).lineHeight(.rem(1)).color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.avatar)) {
                $0.flex(.none)
                    .display(.grid)
                    .placeItems(.center)
                    .width(.px(26))
                    .height(.px(26))
                    .borderRadius(.init(radius: .percentage(50)))
                    .overflow(.hidden)
                    .background(.variable(Variable.deep))
                    .color(.variable(Variable.ink))
                    .fontSize(.rem(0.75))
            }
            Rule(Selector.class(Class.avatar).descendant(Selector.type("svg"))) { $0.width(.px(16)).height(.px(16)) }
            Rule(Selector.class(Class.avatar).descendant(Selector.type("img"))) {
                $0.width(.percent(100)).height(.percent(100)).objectFit(.cover)
            }
            Rule(Selector.class(Class.pill)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .display(.inlineFlex)
                    .alignItems(.center)
                    .justifyContent(.center)
                    .flex(.none)
                    .minHeight(.px(36))
                    .padding(.verticalHorizontal(.px(7), .px(16)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.surface))
                    .color(.variable(Variable.ink))
                    .fontSize(.rem(0.875))
                    .lineHeight(.rem(1.25))
                    .fontWeight(.number(500))
                    .cursor(.pointer)
                    .textDecoration(.none)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.pill).pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.foot).descendant(Selector.class(Class.pill))) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.menu)) {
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
                    .background(.variable(Variable.raised))
                    .color(.variable(Variable.ink))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                    .fontSize(.rem(0.875))
                    .lineHeight(.rem(1.25))
            }
            Rule(Selector.class(Class.menu).pseudo(.popoverOpen)) { $0.display(.grid) }
            Rule(Selector.class(Class.menu).child(Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.out)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .width(.percent(100))
                    .padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .cursor(.pointer)
            }
            Rule(
                Selector.class(Class.menu).child(Selector.type("a")),
                Selector.class(Class.out),
                Selector.class(Class.help).child(Selector.type("summary"))
            ) { $0.display(.flex).alignItems(.center).gap(.px(10)) }
            Rule(
                Selector.class(Class.menu).child(Selector.type("a").pseudo(.hover)),
                Selector.class(Class.out).pseudo(.hover),
                Selector.class(Class.help).child(Selector.type("summary").pseudo(.hover))
            ) { $0.background(.variable(Variable.surface)) }
            Rule(
                Selector.class(Class.menu).child(Selector.type("a")).child(Selector.type("svg")),
                Selector.class(Class.out).child(Selector.type("svg"))
            ) { $0.width(.px(18)).height(.px(18)).flex(.none) }
            Rule(Selector.class(Class.menu).descendant(Selector.type("form"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.menu).child(Selector.type("hr"))) {
                $0.height(.px(1))
                    .margin(.verticalHorizontal(.px(6), .px(4)))
                    .border(.init(width: .px(0)))
                    .background(.variable(Variable.line))
            }
            Rule(Selector.class(Class.who)) {
                $0.padding(.topHorizontalBottom(.px(6), .px(12), .px(8)))
                    .color(.variable(Variable.soft))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.prefs)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(8))
                    .padding(.topHorizontalBottom(.px(2), .px(4), .px(8)))
            }
            Rule(Selector.class(Class.themes)) {
                $0.display(.none)
                    .width(.fitContent)
                    .padding(.px(2))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.surface))
            }
            Rule(scripted.descendant(Selector.class(Class.themes))) { $0.display(.inlineFlex) }
            Rule(Selector.class(Class.themes).descendant(Selector.type("button"))) {
                $0.display(.grid)
                    .placeItems(.center)
                    .width(.px(28))
                    .height(.px(28))
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.none)
                    .color(.variable(Variable.soft))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.themes).descendant(Selector.type("button").attribute("aria-pressed", .equal, "true"))) {
                $0.background(.variable(Variable.page)).color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.help).child(Selector.type("summary"))) {
                $0.padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .cursor(.pointer)
                    .listStyle(.none)
            }
            Rule(Selector.class(Class.help).child(Selector.type("summary").pseudo(Selector.Pseudo.Element.webkitDetailsMarker))) { $0.display(.none) }
            Rule(Selector.class(Class.help).child(Selector.type("summary")).child(Selector.type("span"))) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .auto))
            }
            Rule(Selector.class(Class.sub)) {
                $0.position(.fixed)
                    .left(.px(258))
                    .bottom(.px(66))
                    .width(.px(244))
                    .boxSizing(.borderBox)
                    .display(.grid)
                    .padding(.px(8))
                    .borderRadius(.init(radius: .px(24)))
                    .background(.variable(Variable.raised))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
            }
            Rule(Selector.class(Class.sub).child(Selector.type("a"))) {
                $0.padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.sub).child(Selector.type("a").pseudo(.hover))) { $0.background(.variable(Variable.surface)) }
            Rule(Selector.class(Class.scrim)) { $0.all(.unset).display(.none) }
            Rule(Selector.class(Class.page)) {
                $0.minWidth(.px(0)).display(.flex).flexDirection(.column)
            }
            Rule(Selector.class(Class.bar)) { $0.display(.none) }
            Rule(
                Selector.class(Class.main),
                Selector.class(Class.footer)
            ) {
                $0.boxSizing(.borderBox)
                    .width(.percent(100))
                    .maxWidth(.rem(text))
                    .marginInline(.auto)
                    .paddingInline(.uniform(.px(24)))
            }
            Rule(Selector.class(Class.wide)) { $0.maxWidth(.rem(wide)) }
            Rule(Selector.class(Class.main)) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .auto))
                    .paddingTop(.px(40))
                    .paddingBottom(.px(64))
            }
            Rule(Selector.class(Class.footer)) {
                $0.paddingTop(.px(20))
                    .paddingBottom(.px(20))
                    .color(.variable(Variable.soft))
                    .fontSize(.px(13))
                    .lineHeight(.px(20))
            }
            Rule(Selector.class(Class.footer).descendant(Selector.type("p"))) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.double(.px(4), .px(18)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .px(4)))
            }
            Rule(Selector.class(Class.footer).descendant(Selector.type("a"))) {
                $0.color(.global(.inherit)).textDecoration(.none)
            }
            Rule(Selector.class(Class.footer).descendant(Selector.type("a").pseudo(.hover))) {
                $0.color(.variable(Variable.ink))
            }
            Rule(
                root.pseudo(.not([scripted])).descendant(Selector.pseudo(.`is`([Selector.class(Class.burger), toggle])))
            ) { $0.display(.none).important() }
            Rule(root.pseudo(.not([scripted])).descendant(Selector.class(Class.side))) {
                $0.position(.`static`).transform(.none).visibility(.visible).height(.auto)
            }
            Rule.media(W3C.CSS.Media.pointer(.coarse)) {
                Rule(
                    Selector.class(Class.shell).descendant(Selector.pseudo(.`is`([Selector.class(Class.pill), row]))),
                    Selector.class(Class.menu).child(Selector.type("a")),
                    Selector.class(Class.out)
                ) { $0.minHeight(.px(44)).boxSizing(.borderBox) }
                Rule(Selector.class(Class.icon)) { $0.width(.px(44)).height(.px(44)) }
                Rule(Selector.class(Class.themes).descendant(Selector.type("button"))) { $0.minWidth(.px(44)).minHeight(.px(44)) }
            }
            Rule.media(W3C.CSS.Media.forcedColors(.active)) {
                Rule(Selector.class(Class.pill)) { $0.border(.init(width: .px(1), style: .solid)) }
                Rule(row.class(Class.on)) {
                    $0.outline(.widthStyleColor(.px(2), .solid, .color(.system(.highlight)))).outlineOffset(.px(-2))
                }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let railed = W3C.CSS.Stylesheet {
            Rule.media(W3C.CSS.Media.minWidth(.px(narrow + 1))) {
                Rule(Selector.class(Class.shell).child(Selector.class(Class.side))) {
                    $0.width(.calc(.sum(.px(side), .environment(.safeAreaInsetLeft, fallback: .px(0)))))
                }
                Rule(Selector.class(Class.opening).descendant(Selector.class(Class.side))) {
                    $0.animation(.single(.init(name: "site-reveal", duration: .ms(280), timingFunction: .init(.variable(HTML.Site.Frame.Variable.ease)))))
                }
                Rule(collapsed(Selector.class(Class.shell))) {
                    $0.set(HTML.Site.Frame.Variable.side, .calculation(.sum(.px(rail), .environment(.safeAreaInsetLeft, fallback: .px(0)))))
                }
                Rule(collapsed(Selector.class(Class.side))) {
                    $0.overflow(.visible).zIndex(.integer(30)).background(.variable(Variable.page)).width(.auto)
                }
                Rule(
                    collapsed(brand.descendant(Selector.class(Class.word))),
                    collapsed(brand.descendant(Selector.attribute("data-site-search"))),
                    collapsed(Selector.class(Class.foot).descendant(Selector.class(Class.pill))),
                    collapsed(Selector.class(Class.account).child(Selector.type("span").pseudo(.nthChild(2))))
                ) { $0.display(.none) }
                Rule(collapsed(brand.descendant(toggle))) {
                    $0.position(.absolute).inset(.px(8)).background(.variable(Variable.surface))
                }
                Rule(collapsed(brand.pseudo(.has([.descendant(Selector.class(Class.logo))])).descendant(toggle))) { $0.opacity(0) }
                Rule(
                    collapsed(brand.hover.descendant(toggle)),
                    collapsed(brand.descendant(toggle.focusVisible))
                ) { $0.opacity(1) }
                Rule(collapsed(brand.descendant(Selector.class(Class.logo)))) {
                    $0.transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.15)))
                }
                Rule(
                    collapsed(brand.hover.descendant(Selector.class(Class.logo))),
                    collapsed(brand.pseudo(.has([.descendant(toggle.focusVisible)])).descendant(Selector.class(Class.logo)))
                ) { $0.opacity(0) }
                Rule(collapsed(Selector.class(Class.rows))) { $0.overflow(.visible) }
                Rule(collapsed(row)) { $0.width(.px(36)).color(.variable(Variable.ink)) }
                Rule(collapsed(row.class(Class.trail))) { $0.display(.flex) }
                Rule(
                    collapsed(row.child(Selector.type("span"))),
                    collapsed(brand.descendant(Selector.class(Class.tip)))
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
                        .background(.variable(Variable.raised))
                        .color(.variable(Variable.ink))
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
                Rule(collapsed(row.pseudo(reached).child(Selector.type("span")))) {
                    $0.opacity(1)
                        .transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.15)))
                }
                Rule(collapsed(brand.descendant(Selector.class(Class.icon).pseudo(reached)).descendant(Selector.class(Class.tip)))) {
                    $0.transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.15)))
                }
                Rule(collapsed(row.child(Selector.type("span")).descendant(Selector.type("kbd")))) {
                    $0.all(.unset)
                        .opacity(1)
                        .marginRight(.px(-6))
                        .padding(.verticalHorizontal(.px(0), .px(7)))
                        .borderRadius(.init(radius: .px(999)))
                        .background(.variable(Variable.deep))
                        .color(.variable(Variable.soft))
                        .fontSize(.rem(0.75))
                }
                Rule(collapsed(Selector.class(Class.account))) { $0.flex(.none).paddingRight(.px(5)) }
            }
            Rule.media(W3C.CSS.Media.hover(.none).and(W3C.CSS.Media.minWidth(.px(narrow + 1)))) {
                Rule(collapsed(brand.descendant(toggle))) { $0.opacity(1) }
                Rule(collapsed(brand.descendant(Selector.class(Class.mark)))) { $0.visibility(.hidden) }
            }
            Rule.media(W3C.CSS.Media.pointer(.coarse).and(W3C.CSS.Media.minWidth(.px(narrow + 1)))) {
                Rule(collapsed(brand.descendant(toggle))) { $0.inset(.px(4)) }
            }
            Rule.keyframes("site-reveal") {
                Rule.keyframe(.from) { $0.clipPath(.custom("inset(0 208px 0 0)")) }
                Rule.keyframe(.to) { $0.clipPath(.custom("inset(0 0 0 0)")) }
            }
            Rule.media(W3C.CSS.Media.prefersReducedMotion()) {
                Rule(Selector.class(Class.opening).descendant(Selector.class(Class.side))) { $0.animation(.none) }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let drawn = W3C.CSS.Stylesheet {
            Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                Rule(Selector.class(Class.shell)) {
                    $0.gridTemplateColumns(.tracks([.minMax(.px(0), .fr(1))]))
                }
                Rule(Selector.class(Class.side)) { $0.position(.`static`).height(.auto) }
                Rule(brand) { $0.paddingLeft(.px(18)) }
                Rule(scripted.descendant(Selector.class(Class.shell)).descendant(Selector.class(Class.side))) {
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
                Rule(scripted.descendant(Selector.class(Class.shell).class(Class.sided)).descendant(Selector.class(Class.side))) {
                    $0.transform(.none)
                        .visibility(.visible)
                        .transition(.list(eased("transform", .s(0.25)), W3C.CSS.Transition(property: .custom("visibility"), duration: .s(0))))
                        .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                }
                Rule(Selector.class(Class.shell).class(Class.sided).descendant(Selector.class(Class.scrim))) {
                    $0.display(.block)
                        .position(.fixed)
                        .inset(.px(0))
                        .zIndex(.integer(29))
                        .background(.rgba(0, 0, 0, 0.3))
                }
                Rule(scripted.descendant(Selector.class(Class.bar))) {
                    $0.display(.grid)
                        .gridTemplateColumns(.tracks([.px(44), .minMax(.px(0), .fr(1)), .minMax(.px(44), .auto)]))
                        .gap(.px(8))
                        .alignItems(.center)
                        .minHeight(.px(60))
                        .padding(.verticalHorizontal(.px(8), .px(14)))
                }
                Rule(Selector.class(Class.bar).descendant(Selector.class(Class.mark))) { $0.justifySelf(.center) }
                Rule(
                    Selector.class(Class.bar).child(Selector.pseudo(.lastChild).pseudo(.not([Selector.class(Class.mark), Selector.class(Class.burger)])))
                ) { $0.justifySelf(.end).margin(.px(0)) }
                Rule(Selector.class(Class.bar).descendant(Selector.class(Class.burger))) {
                    $0.margin(.px(0)).width(.px(44)).height(.px(44))
                }
                Rule(Selector.class(Class.bar).descendant(Selector.class(Class.burger)).descendant(Selector.type("svg"))) {
                    $0.width(.px(22)).height(.px(22))
                }
                Rule(Selector.class(Class.sub)) {
                    $0.position(.`static`)
                        .width(.auto)
                        .padding(.sides(.px(0), .px(0), .px(0), .px(28)))
                        .boxShadow(.none)
                        .background(.none)
                }
                Rule(Selector.class(Class.help).attribute("open").child(Selector.type("summary")).child(Selector.type("svg").pseudo(.lastChild))) {
                    $0.transform(.rotate(.deg(90)))
                }
                Rule(
                    Selector.class(Class.main),
                    Selector.class(Class.footer)
                ) { $0.paddingInline(.uniform(.px(20))) }
                Rule(Selector.class(Class.main)) { $0.paddingTop(.px(12)) }
            }
            Rule.media(W3C.CSS.Media.prefersReducedMotion()) {
                Rule(Selector.class(Class.side)) { $0.transition(.none).important() }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        public static let finder = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.finder)) {
                $0.padding(.px(0))
                    .border(.init(width: .px(0)))
                    .width(.calc(.difference(.percentage(100), .px(32))))
                    .maxWidth(.px(600))
                    .maxHeight(.vh(76))
                    .margin(.topHorizontalBottom(.vh(12), .auto, .auto))
                    .borderRadius(.init(radius: .px(24)))
                    .background(.variable(Variable.page))
                    .color(.variable(Variable.ink))
                    .boxShadow(.variable(HTML.Site.Frame.Variable.pop))
                    .overflow(.hidden)
                    .flexDirection(.column)
            }
            Rule(Selector.class(Class.finder).attribute("open")) {
                $0.display(.flex)
                    .animation(.single(.init(name: "site-found", duration: .s(0.18), timingFunction: .variable(HTML.Site.Frame.Variable.ease))))
            }
            Rule.keyframes("site-found") {
                Rule.keyframe(.from) { $0.opacity(0).transform(.compound([.scale(sx: 0.98)])) }
            }
            Rule(Selector.class(Class.finder).pseudo(Selector.Pseudo.Element.backdrop)) {
                $0.background(.rgba(0, 0, 0, 0.25))
                    .webkit(W3C.CSS.BackdropFilter.filter(.blur(.px(2))))
                    .backdropFilter(.filter(.blur(.px(2))))
            }
            Rule(Selector.class(Class.fhead)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(12))
                    .margin(.px(0))
                    .padding(.sides(.px(16), .px(16), .px(4), .px(24)))
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.fhead).child(Selector.type("svg"))) { $0.display(.none) }
            Rule(Selector.class(Class.fhead).descendant(Selector.type("input"))) {
                $0.all(.unset)
                    .flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minWidth(.px(0))
                    .height(.px(48))
                    .fontSize(.px(16))
                    .color(.variable(Variable.ink))
                    .textOverflow(.ellipsis)
            }
            Rule(Selector.class(Class.fhead).descendant(Selector.type("input").pseudo(Selector.Pseudo.Element.placeholder))) {
                $0.color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.fhead).descendant(Selector.type("input").pseudo(Selector.Pseudo.Element.webkitSearchCancelButton))) {
                $0.display(.none)
            }
            Rule(Selector.class(Class.fclose)) {
                $0.display(.grid)
                    .placeItems(.center)
                    .width(.px(32))
                    .height(.px(32))
                    .flex(.none)
                    .border(.init(width: .px(0)))
                    .borderRadius(.init(radius: .percentage(50)))
                    .background(.none)
                    .color(.variable(Variable.soft))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.fclose).pseudo(.hover)) { $0.background(.variable(Variable.surface)) }
            Rule(Selector.class(Class.fbody)) { $0.overflowY(.auto).padding(.topHorizontalBottom(.px(8), .px(16), .px(16))) }
            Rule(Selector.class(Class.fhd)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .margin(.px(0))
                    .padding(.topHorizontalBottom(.px(4), .px(8), .px(0)))
                    .fontSize(.px(12))
                    .fontWeight(.number(600))
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.fhd).child(Selector.type("p"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.fhd).child(Selector.type("a"))) {
                $0.display(.inlineFlex)
                    .alignItems(.center)
                    .gap(.px(2))
                    .fontWeight(.number(500))
                    .color(.variable(Variable.ink))
                    .textDecoration(.underline)
                    .textUnderlineOffset(.px(2))
            }
            Rule(Selector.class(Class.fpills).next(Selector.class(Class.fhd))) { $0.marginTop(.px(20)) }
            Rule(Selector.class(Class.fpills)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.px(8))
                    .listStyle(.none)
                    .margin(.topHorizontalBottom(.px(8), .px(0), .px(0)))
                    .padding(.verticalHorizontal(.px(0), .px(8)))
            }
            Rule(Selector.class(Class.fpill)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(8))
                    .minHeight(.px(32))
                    .boxSizing(.borderBox)
                    .padding(.verticalHorizontal(.px(0), .px(12)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.surface))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
                    .fontSize(.px(13))
                    .fontWeight(.number(500))
                    .transition(eased("background-color", .s(0.15)))
            }
            Rule(Selector.class(Class.fpill).pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.fart)) {
                $0.display(.inlineGrid)
                    .placeItems(.center)
                    .width(.px(36))
                    .height(.px(36))
                    .flex(.none)
                    .borderRadius(.init(radius: .px(10)))
                    .background(.variable(Variable.deep))
                    .color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.fgroup)) { $0.marginBottom(.px(8)) }
            Rule(Selector.class(Class.fgroup).descendant(Selector.class(Class.fhd))) { $0.paddingBottom(.px(4)) }
            Rule(Selector.class(Class.fopt)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(12))
                    .borderRadius(.init(radius: .px(12)))
                    .padding(.px(8))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.fopt).attribute("hidden")) { $0.display(.none) }
            Rule(Selector.class(Class.fopt).child(Selector.type("span").pseudo(.lastChild))) {
                $0.display(.grid)
                    .minWidth(.px(0))
                    .flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
            }
            Rule(Selector.class(Class.fopt).descendant(Selector.type("b"))) {
                $0.fontSize(.px(14))
                    .fontWeight(.number(500))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.fopt).descendant(Selector.type("b")).descendant(Selector.type("strong"))) { $0.fontWeight(.number(700)) }
            Rule(Selector.class(Class.fopt).descendant(Selector.type("small"))) {
                $0.fontSize(.px(13))
                    .color(.variable(Variable.soft))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.fopt).attribute("aria-selected", .equal, "true")) {
                $0.background(.variable(Variable.ink)).color(.variable(Variable.onInk))
            }
            Rule(Selector.class(Class.fopt).attribute("aria-selected", .equal, "true").descendant(Selector.type("small"))) {
                $0.color(.variable(Variable.onInk))
            }
            Rule(Selector.class(Class.fopt).attribute("aria-selected", .equal, "true").descendant(Selector.class(Class.fart))) {
                $0.background(.variable(Variable.page))
            }
            Rule(Selector.class(Class.fnone)) {
                $0.margin(.px(0))
                    .padding(.verticalHorizontal(.px(12), .px(8)))
                    .color(.variable(Variable.soft))
                    .fontSize(.px(14))
            }
            Rule(Selector.class(Class.fkeys)) {
                $0.display(.flex)
                    .gap(.px(16))
                    .padding(.verticalHorizontal(.px(10), .px(20)))
                    .borderTop(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .fontSize(.px(12))
                    .color(.variable(Variable.soft))
            }
            Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                Rule(Selector.class(Class.finder)) { $0.marginTop(.vh(8)) }
                Rule(Selector.class(Class.fkeys)) { $0.display(.none) }
            }
        }

        public static let settings = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.settings)) { $0.display(.grid).gap(.px(16)) }
            Rule(Selector.class(Class.sethead).child(Selector.type("h1"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.sethead).child(Selector.type("p"))) {
                $0.margin(.topHorizontalBottom(.px(6), .px(0), .px(0))).color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.setting)) {
                $0.display(.grid)
                    .gap(.px(12))
                    .justifyItems(.start)
                    .padding(.px(20))
                    .borderRadius(.init(radius: .px(16)))
                    .background(.variable(Variable.surface))
            }
            Rule(Selector.class(Class.setting).child(Selector.type("h2"))) { $0.margin(.px(0)).fontSize(.px(16)) }
            Rule(Selector.class(Class.setting).child(Selector.type("p"))) { $0.margin(.px(0)).color(.variable(Variable.soft)) }
            Rule(Selector.class(Class.setrow)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .flexWrap(.wrap)
                    .gap(.px(12))
                    .justifySelf(.stretch)
            }
            Rule(Selector.class(Class.setrow).descendant(Selector.class(Class.themes))) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.setgo)) {
                $0.display(.inlineFlex)
                    .alignItems(.center)
                    .minHeight(.px(36))
                    .boxSizing(.borderBox)
                    .padding(.verticalHorizontal(.px(0), .px(14)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.page))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
                    .fontSize(.px(14))
                    .fontWeight(.number(500))
            }
            Rule(Selector.class(Class.setgo).pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
        }
    }

    extension HTML.Site.Frame.Sheet {
        static let ready = Selector.class(Class.scroller).attribute("data-ready")
        static let grid = Selector.class(Class.scroller).class(Class.grid)
        static let gridTrack = grid.descendant(Selector.class(Class.track))
        static let gridRows = grid.descendant(Selector.class(Class.track).pseudo(.has([.child(Selector.type("li").pseudo(.nthChild(5)))])))

        public static let scrolled = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.scroller)) {
                $0.display(.grid)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(Selector.class(Class.scroller).descendant(Selector.class(Class.track))) {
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
            Rule(Selector.class(Class.scroller).descendant(Selector.class(Class.track).pseudo(Selector.Pseudo.Element.webkitScrollbar))) {
                $0.display(.none)
            }
            Rule(Selector.class(Class.scroller).descendant(Selector.class(Class.track)).child(Selector.type("li"))) {
                $0.scrollSnapAlign(.start)
                    .minWidth(.px(0))
            }
            Rule(Selector.class(Class.arrows)) {
                $0.display(.none)
                    .justifySelf(.end)
                    .gap(.px(8))
                    .marginBottom(.px(12))
            }
            Rule(ready.descendant(Selector.class(Class.arrows))) { $0.display(.flex) }
            Rule(Selector.class(Class.scroller).class(Class.still).descendant(Selector.class(Class.arrows))) { $0.display(.none) }
            Rule(Selector.class(Class.round)) {
                $0.display(.grid)
                    .placeItems(.center)
                    .width(.px(36))
                    .height(.px(36))
                    .padding(.px(0))
                    .border(.init(width: .px(0), style: W3C.CSS.LineStyle.none, color: .currentColor))
                    .borderRadius(.init(radius: .percentage(50)))
                    .background(.variable(Variable.surface))
                    .color(.variable(Variable.ink))
                    .cursor(.pointer)
                    .transition(eased("background-color", .s(0.15)))
            }
            Rule(Selector.class(Class.round).pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.round).pseudo(.disabled)) {
                $0.opacity(0.4)
                    .cursor(.`default`)
                    .background(.variable(Variable.surface))
            }
            Rule(Selector.class(Class.dots)) {
                $0.display(.none)
                    .justifyContent(.center)
                    .gap(.px(8))
                    .marginTop(.px(16))
            }
            Rule(ready.descendant(Selector.class(Class.dots))) { $0.display(.flex) }
            Rule(Selector.class(Class.dots).descendant(Selector.type("span"))) {
                $0.width(.px(8))
                    .height(.px(8))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.deep))
                    .cursor(.pointer)
                    .transition(
                        .list(
                            W3C.CSS.Transition(property: .custom("width"), duration: .s(0.45), timingFunction: .init(.cubicBezier(0.32, 0.72, 0, 1))),
                            W3C.CSS.Transition(property: .custom("background-color"), duration: .s(0.45), timingFunction: .init(.cubicBezier(0.32, 0.72, 0, 1)))
                        )
                    )
            }
            Rule(Selector.class(Class.dots).descendant(Selector.type("span").class(Class.on))) {
                $0.width(.px(24))
                    .background(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.headed)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(12))
                    .marginBottom(.px(16))
            }
            Rule(Selector.class(Class.headed).child(Selector.type("h2"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.headed).descendant(Selector.class(Class.arrows))) { $0.marginBottom(.px(0)) }
            Rule(grid.descendant(Selector.class(Class.headed))) { $0.marginBottom(.px(24)) }
            Rule(grid.descendant(Selector.class(Class.dots))) { $0.marginTop(.px(24)) }
            Rule(gridTrack) { $0.gridAutoColumns(.calc(.variable(HTML.Site.Frame.Variable.column, fallback: .percentage(82)))) }
            Rule(gridTrack.child(Selector.type("li"))) { $0.display(.grid) }
            Rule.media(W3C.CSS.Media.minWidth(.px(721))) {
                Rule(gridTrack) { $0.gridAutoColumns(.calc(.quotient(.difference(.percentage(100), .px(16)), .number(2)))) }
                Rule(gridRows) { $0.gridTemplateRows(.repeat(2, [.auto])).rowGap(.px(32)) }
                Rule(gridRows.child(Selector.type("li"))) { $0.scrollSnapAlign(.none) }
                Rule(gridRows.child(Selector.type("li").pseudo(.nthChild(.init(step: 4, offset: 1))))) { $0.scrollSnapAlign(.start) }
            }
            Rule.media(W3C.CSS.Media.minWidth(.px(1024))) {
                Rule(gridTrack, gridRows) {
                    $0.margin(.px(0))
                        .padding(.px(0))
                        .overflow(.visible)
                        .gridAutoFlow(.row)
                        .gridTemplateColumns(.repeat(3, [.minMax(.px(0), .fr(1))]))
                        .gridTemplateRows(.none)
                        .gap(.double(.px(32), .px(16)))
                }
                Rule(
                    grid.attribute("data-ready").descendant(Selector.class(Class.arrows)),
                    grid.attribute("data-ready").descendant(Selector.class(Class.dots))
                ) { $0.display(.none) }
            }
            Rule(Selector.class(Class.slide)) {
                $0.position(.relative)
                    .flex(.custom(grow: 0, shrink: 0, basis: .percentage(88)))
                    .maxWidth(.rem(36))
                    .minWidth(.px(0))
                    .margin(.px(0))
                    .scrollSnapAlign(.start)
            }
            Rule(Selector.class(Class.slide).descendant(Selector.type("figcaption"))) {
                $0.display(.flex)
                    .alignItems(.center)
                    .minHeight(.px(32))
                    .paddingRight(.px(40))
                    .fontSize(.px(13))
                    .fontWeight(.number(500))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .px(6)))
            }
            Rule(Selector.class(Class.slide).descendant(Selector.class(Class.snippet))) {
                $0.position(.static)
                    .margin(.px(0))
            }
            Rule(Selector.class(Class.slide).descendant(Selector.class(Class.copy))) {
                $0.top(.px(0))
                    .right(.px(0))
            }
            Rule(Selector.class(Class.slide).descendant(Selector.class(Class.code))) {
                $0.padding(.sides(.rem(1), .rem(1.25), .rem(1), .rem(1.25)))
            }
        }
    }
#endif
