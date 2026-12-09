#if CSS
    public import CSS

    extension HTML.Site {
        /// The rules of style every page of a site shares. They read the theme's custom properties
        /// and name no color, so one sheet draws every site in its own palette.
        public enum Sheet {}
    }

    extension HTML.Site.Sheet {
        typealias Selector = W3C.CSS.Selector
        typealias Rule = W3C.CSS.Rule
        typealias Class = HTML.Site.Class
        typealias Variable = HTML.Theme.Variable

        /// The width in pixels below which a table's rows become blocks.
        public static let narrow = 640.0

        static let sans: W3C.CSS.FontFamily = .families([
            .generic(.systemUi), .generic(.appleSystem), .specific("Segoe UI"), .generic(.sansSerif),
        ])
        static let mono: W3C.CSS.FontFamily = .families([
            .generic(.uiMonospace), .specific("SFMono-Regular"), .specific("Menlo"), .specific("Consolas"), .generic(.monospace),
        ])

        /// The theme's custom properties, the page's rules and the parts' rules, then `more`, as the text of
        /// one sheet. A site whose pages stand in a frame takes `HTML.Site.Frame.Sheet.text(_:adding:)`.
        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            ([W3C.CSS.Stylesheet(theme), base, parts, forms, listing] + more)
                .map(W3C.CSS.Stylesheet.Formatter().callAsFunction)
                .joined()
        }
    }

    extension HTML.Site.Sheet {
        /// The page, its text and its headings.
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
        /// What a page is built from: a lead, a button, cards, a note, a table and a block of code.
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
            Rule(Selector.class(Class.code)) {
                $0.position(.relative)
                    .background(.variable(Variable.surface))
                    .borderRadius(.init(radius: .px(16)))
                    .padding(.verticalHorizontal(.rem(1), .rem(1.25)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
                    .overflowX(.auto)
                    .overflowWrap(.normal)
                    .fontSize(.px(14))
                    .lineHeight(.multiple(1.5))
            }
            Rule(Selector.class(Class.copy)) {
                $0.float(.right)
                    .font(.global(.inherit))
                    .fontFamily(sans)
                    .fontSize(.px(12))
                    .lineHeight(.px(18))
                    .fontWeight(.number(500))
                    .color(.variable(Variable.soft))
                    .background(.variable(Variable.page))
                    .border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .borderRadius(.init(radius: .px(999)))
                    .padding(.verticalHorizontal(.px(2), .px(10)))
                    .margin(.sides(.px(0), .px(0), .px(0), .rem(0.75)))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.copy).pseudo(.hover)) {
                $0.color(.variable(Variable.ink))
                    .background(.variable(Variable.deep))
            }
            Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                Rule(Selector.class(Class.table).descendant(Selector.type("thead"))) { $0.display(.none) }
                Rule(Selector.class(Class.table).descendant(Selector.type("tr"))) {
                    $0.display(.block)
                        .paddingBlock(.uniform(.rem(0.75)))
                        .borderBottom(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                }
                Rule(Selector.class(Class.table).descendant(Selector.type("td"))) {
                    $0.display(.flex)
                        .flexWrap(.wrap)
                        .justifyContent(.spaceBetween)
                        .gap(.rem(1))
                        .padding(.verticalHorizontal(.rem(0.1), .px(0)))
                        .border(.init(width: .px(0)))
                }
                Rule(Selector.class(Class.table).descendant(Selector.type("td").pseudo(.empty))) { $0.display(.none) }
                Rule(Selector.class(Class.table).descendant(Selector.type("td").pseudo(.firstChild))) {
                    $0.display(.block)
                        .fontWeight(.number(500))
                        .paddingBottom(.rem(0.25))
                }
                Rule(Selector.class(Class.table).descendant(Selector.type("td").pseudo(Selector.Pseudo.Element.before))) {
                    $0.content(.attr(name: "data-head"))
                        .fontSize(.px(14))
                        .color(.variable(Variable.soft))
                }
                Rule(Selector.class(Class.table).descendant(Selector.type("td").pseudo(.firstChild).pseudo(Selector.Pseudo.Element.before))) {
                    $0.display(.none)
                }
            }
        }
    }
#endif
