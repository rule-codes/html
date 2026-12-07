#if Site
    public import CSS
    public import HTML_CSS

    extension HTML.Site.Frame {
        /// The rules of style of the frame. They read the theme's custom properties and name no color.
        public enum Sheet {}
    }

    extension HTML.Site.Frame.Sheet {
        typealias Selector = W3C.CSS.Selector
        typealias Rule = W3C.CSS.Rule
        typealias Class = HTML.Site.Class
        typealias Variable = HTML.Theme.Variable

        /// The width of the open sidebar and of the rail, in pixels; the width of a column for reading and
        /// of a column for tables, in rem; and the widest screen, in pixels, on which the sidebar is a drawer.
        public static let side = 260.0
        public static let rail = 52.0
        public static let text = 46.0
        public static let wide = 72.0
        public static let narrow = 760.0

        /// The theme's custom properties, the page's rules, the parts' rules and the frame's, then `more`,
        /// as the text of one sheet.
        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            HTML.Site.Sheet.text(theme, adding: [shell, railed, drawn] + more)
        }

        static let root = Selector.pseudo(.root)
        static let scripted = Selector.class("js")
        static func collapsed(_ selector: Selector) -> Selector {
            Selector.class(Class.sideless).descendant(selector)
        }
        static let reached = Selector.Pseudo.Class.is([.pseudo(.hover), .pseudo(.focusVisible)])
    }

    extension HTML.Site.Frame.Sheet {
        /// The shell, the sidebar with its rows, its foot and its menu, the page beside it and the footer.
        public static let shell = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.shell)) {
                $0.display(.grid)
                    .gridTemplateColumns(.tracks([.px(side), .minMax(.px(0), .fr(1))]))
                    .minHeight(.dvh(100))
            }
            Rule(
                root.pseudo(.not([Selector.class(Class.settled)])).descendant(Selector.class(Class.shell)),
                root.pseudo(.not([Selector.class(Class.settled)])).descendant(Selector.class(Class.shell)).descendant(Selector.universal)
            ) { $0.transition(.none).important() }
            Rule(Selector.class(Class.side)) {
                $0.display(.flex)
                    .flexDirection(.column)
                    .position(.sticky)
                    .top(.px(0))
                    .height(.dvh(100))
                    .minHeight(.px(0))
                    .background(.variable(Variable.surface))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
            }
            Rule(Selector.class(Class.brand)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .gap(.px(8))
                    .minHeight(.px(52))
                    .padding(.sides(.px(0), .px(8), .px(0), .px(17)))
                    .marginBottom(.px(6))
            }
            Rule(Selector.class(Class.mark)) {
                $0.color(.variable(Variable.ink))
                    .fontSize(.px(16))
                    .fontWeight(.number(600))
                    .letterSpacing(.em(-0.01))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.icon)) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .display(.grid)
                    .placeItems(.center)
                    .flex(.none)
                    .width(.px(36))
                    .height(.px(36))
                    .borderRadius(.init(radius: .percentage(50)))
                    .color(.variable(Variable.soft))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.icon).pseudo(.hover)) {
                $0.background(.variable(Variable.deep)).color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.rows)) {
                $0.flex(.custom(grow: 1, shrink: 1, basis: .percentage(0)))
                    .minHeight(.px(0))
                    .overflowY(.auto)
                    .padding(.topHorizontalBottom(.px(0), .px(8), .px(12)))
            }
            Rule(Selector.class(Class.row)) {
                $0.position(.relative)
                    .boxSizing(.borderBox)
                    .display(.flex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .minHeight(.px(36))
                    .padding(.verticalHorizontal(.px(6), .px(9)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(Variable.ink))
                    .textDecoration(.none)
            }
            Rule(Selector.class(Class.row).next(Selector.class(Class.row))) { $0.marginTop(.px(4)) }
            Rule(Selector.class(Class.row).pseudo(.hover)) { $0.background(.variable(Variable.deep)) }
            Rule(Selector.class(Class.row).class(Class.on)) {
                $0.background(.variable(Variable.deep)).fontWeight(.number(500))
            }
            Rule(Selector.class(Class.row).child(Selector.type("svg"))) {
                $0.flex(.none).width(.px(18)).height(.px(18))
            }
            Rule(Selector.class(Class.row).child(Selector.type("span"))) {
                $0.minWidth(.px(0))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.foot)) {
                $0.display(.flex)
                    .alignItems(.center)
                    .gap(.px(6))
                    .minHeight(.px(62))
                    .padding(.px(8))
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
            Rule(Selector.class(Class.account).child(Selector.type("span").pseudo(.lastChild))) { $0.minWidth(.px(0)) }
            Rule(Selector.class(Class.account).descendant(Selector.type("b"))) {
                $0.display(.block)
                    .fontWeight(.number(500))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.account).descendant(Selector.type("small"))) {
                $0.display(.block)
                    .fontSize(.px(12))
                    .lineHeight(.px(16))
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.avatar)) {
                $0.flex(.none)
                    .display(.grid)
                    .placeItems(.center)
                    .width(.px(26))
                    .height(.px(26))
                    .borderRadius(.init(radius: .percentage(50)))
                    .background(.variable(Variable.deep))
                    .color(.variable(Variable.ink))
            }
            Rule(Selector.class(Class.pill)) {
                $0.boxSizing(.borderBox)
                    .display(.inlineFlex)
                    .alignItems(.center)
                    .justifyContent(.center)
                    .flex(.none)
                    .minHeight(.px(36))
                    .padding(.verticalHorizontal(.px(7), .px(16)))
                    .borderRadius(.init(radius: .px(999)))
                    .background(.variable(Variable.deep))
                    .color(.variable(Variable.ink))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
                    .fontWeight(.number(500))
                    .textDecoration(.none)
                    .whiteSpace(.nowrap)
            }
            Rule(Selector.class(Class.pill).pseudo(.hover)) { $0.background(.variable(Variable.line)) }
            Rule(Selector.class(Class.menu)) {
                $0.inset(.auto)
                    .position(.fixed)
                    .left(.px(8))
                    .bottom(.px(66))
                    .width(.px(244))
                    .boxSizing(.borderBox)
                    .margin(.px(0))
                    .padding(.px(8))
                    .border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .borderRadius(.init(radius: .px(24)))
                    .background(.variable(Variable.raised))
                    .color(.variable(Variable.ink))
                    .fontSize(.px(14))
                    .lineHeight(.px(20))
            }
            Rule(Selector.class(Class.menu).pseudo(.popoverOpen)) { $0.display(.grid) }
            Rule(
                Selector.class(Class.menu).child(Selector.type("a")),
                Selector.class(Class.out)
            ) {
                $0.all(.unset)
                    .boxSizing(.borderBox)
                    .display(.flex)
                    .alignItems(.center)
                    .gap(.px(10))
                    .width(.percent(100))
                    .padding(.verticalHorizontal(.px(8), .px(12)))
                    .borderRadius(.init(radius: .px(12)))
                    .color(.variable(Variable.ink))
                    .cursor(.pointer)
            }
            Rule(
                Selector.class(Class.menu).child(Selector.type("a").pseudo(.hover)),
                Selector.class(Class.out).pseudo(.hover)
            ) { $0.background(.variable(Variable.surface)) }
            Rule(Selector.class(Class.menu).descendant(Selector.type("form"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.menu).child(Selector.type("hr"))) {
                $0.height(.px(1))
                    .margin(.verticalHorizontal(.px(6), .px(4)))
                    .border(.init(width: .px(0)))
                    .background(.variable(Variable.line))
            }
            Rule(Selector.class(Class.who)) {
                $0.padding(.topHorizontalBottom(.px(6), .px(12), .px(2)))
                    .color(.variable(Variable.soft))
                    .overflow(.hidden)
                    .textOverflow(.ellipsis)
                    .whiteSpace(.nowrap)
            }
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
                root.pseudo(.not([scripted])).descendant(Selector.attribute("data-site-side"))
            ) { $0.display(.none).important() }
        }
    }

    extension HTML.Site.Frame.Sheet {
        /// On a wide screen, the sidebar the reader collapsed: a rail that shows each row's glyph and names
        /// the row beside it under the cursor or the keyboard's focus.
        public static let railed = W3C.CSS.Stylesheet {
            Rule.media(W3C.CSS.Media.minWidth(.px(narrow + 1))) {
                Rule(collapsed(Selector.class(Class.shell))) {
                    $0.gridTemplateColumns(.tracks([.px(rail), .minMax(.px(0), .fr(1))]))
                }
                Rule(collapsed(Selector.class(Class.side))) {
                    $0.background(.variable(Variable.page)).zIndex(.integer(30))
                }
                Rule(
                    collapsed(Selector.class(Class.brand).descendant(Selector.class(Class.mark))),
                    collapsed(Selector.class(Class.foot).descendant(Selector.class(Class.pill))),
                    collapsed(Selector.class(Class.account).child(Selector.type("span").pseudo(.lastChild)))
                ) { $0.display(.none) }
                Rule(collapsed(Selector.class(Class.brand))) { $0.padding(.verticalHorizontal(.px(0), .px(8))) }
                Rule(collapsed(Selector.class(Class.rows))) { $0.overflow(.visible) }
                Rule(collapsed(Selector.class(Class.row))) { $0.width(.px(36)) }
                Rule(collapsed(Selector.class(Class.row).child(Selector.type("span")))) {
                    $0.position(.absolute)
                        .zIndex(.integer(40))
                        .top(.px(4))
                        .left(.px(44))
                        .padding(.verticalHorizontal(.px(4), .px(12)))
                        .borderRadius(.init(radius: .px(999)))
                        .border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                        .background(.variable(Variable.raised))
                        .color(.variable(Variable.ink))
                        .fontSize(.px(13))
                        .fontWeight(.number(500))
                        .overflow(.visible)
                        .pointerEvents(.none)
                        .opacity(0)
                }
                Rule(collapsed(Selector.class(Class.row).pseudo(reached).child(Selector.type("span")))) {
                    $0.opacity(1)
                        .transition(W3C.CSS.Transition(property: .custom("opacity"), duration: .s(0.12), delay: .s(0.15)))
                }
                Rule(collapsed(Selector.class(Class.account))) { $0.flex(.none) }
            }
        }
    }

    extension HTML.Site.Frame.Sheet {
        /// On a narrow screen: the navigation bar above the page, and the sidebar as a drawer over it.
        public static let drawn = W3C.CSS.Stylesheet {
            Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                Rule(Selector.class(Class.shell)) {
                    $0.gridTemplateColumns(.tracks([.minMax(.px(0), .fr(1))]))
                }
                Rule(Selector.class(Class.side)) {
                    $0.position(.static).height(.auto)
                }
                Rule(scripted.descendant(Selector.class(Class.side))) {
                    $0.position(.fixed)
                        .zIndex(.integer(30))
                        .inset(.sides(top: .from(.px(0)), right: .auto, bottom: .from(.px(0)), left: .from(.px(0))))
                        .width(.calc(.minimum([.px(300), .vw(84)])))
                        .height(.auto)
                        .boxSizing(.borderBox)
                        .transform(.translateX(.percentage(-102)))
                        .visibility(.hidden)
                        .transition(
                            .list(
                                W3C.CSS.Transition(property: .custom("transform"), duration: .s(0.25)),
                                W3C.CSS.Transition(property: .custom("visibility"), duration: .s(0.25))
                            )
                        )
                }
                Rule(scripted.descendant(Selector.class(Class.shell).class(Class.sided)).descendant(Selector.class(Class.side))) {
                    $0.transform(.none)
                        .visibility(.visible)
                        .borderRight(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                        .transition(
                            .list(
                                W3C.CSS.Transition(property: .custom("transform"), duration: .s(0.25)),
                                W3C.CSS.Transition(property: .custom("visibility"), duration: .s(0))
                            )
                        )
                }
                Rule(Selector.class(Class.shell).class(Class.sided).descendant(Selector.class(Class.scrim))) {
                    $0.display(.block)
                        .position(.fixed)
                        .inset(.px(0))
                        .zIndex(.integer(29))
                        .background(.variable(Variable.ink))
                        .opacity(0.3)
                }
                Rule(scripted.descendant(Selector.class(Class.bar))) {
                    $0.display(.grid)
                        .gridTemplateColumns(.tracks([.px(44), .minMax(.px(0), .fr(1)), .minMax(.px(44), .auto)]))
                        .gap(.px(8))
                        .alignItems(.center)
                        .minHeight(.px(60))
                        .padding(.verticalHorizontal(.px(8), .px(14)))
                }
                Rule(Selector.class(Class.bar).descendant(Selector.class(Class.mark))) { $0.textAlign(.center) }
                Rule(Selector.class(Class.bar).descendant(Selector.class(Class.pill))) {
                    $0.justifySelf(.end).background(.variable(Variable.surface))
                }
                Rule(
                    Selector.class(Class.icon),
                    Selector.class(Class.burger)
                ) { $0.width(.px(44)).height(.px(44)) }
                Rule(Selector.class(Class.row)) { $0.minHeight(.px(44)) }
                Rule(Selector.class(Class.menu)) { $0.bottom(.px(70)) }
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
#endif
