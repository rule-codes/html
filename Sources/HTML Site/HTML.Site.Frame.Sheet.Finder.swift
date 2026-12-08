#if Site
    public import CSS
    public import HTML_CSS

    extension HTML.Site.Frame.Sheet {
        /// The finder: the dialog over a dimmed page, its field, its list with the start, groups and options, and
        /// the keys at its foot, which a narrow screen leaves out.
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

        /// The settings page: its head, each section as a card, a row with its control at its end, and the way
        /// elsewhere as a quiet button.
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
#endif
