#if CSS
    public import CSS

    extension HTML.Site.Sheet {
        /// A form's fields, a notice, the row of languages and a policy.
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

        /// A listing of rows, each with its headline, what it opens to and its buttons, and the count on a chip.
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
