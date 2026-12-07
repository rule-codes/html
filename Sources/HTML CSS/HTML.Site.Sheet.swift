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

        /// The width of a column for reading and of a column for tables, in rem, and the width in
        /// pixels below which a table's rows become blocks.
        public static let text = 46.0
        public static let wide = 72.0
        public static let narrow = 640.0

        static let sans: W3C.CSS.FontFamily = .families([
            .generic(.systemUi), .generic(.appleSystem), .specific("Segoe UI"), .generic(.sansSerif),
        ])
        static let mono: W3C.CSS.FontFamily = .families([
            .generic(.uiMonospace), .specific("SFMono-Regular"), .specific("Menlo"), .specific("Consolas"), .generic(.monospace),
        ])

        /// The theme's custom properties, then every rule of the site, as the text of one sheet.
        public static func text(_ theme: HTML.Theme, adding more: [W3C.CSS.Stylesheet] = []) -> String {
            ([W3C.CSS.Stylesheet(theme), base, frame, parts] + more)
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
                    .fontSize(.px(17))
                    .lineHeight(.multiple(1.55))
                    .overflowWrap(.anywhere)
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
                $0.fontSize(.rem(2.5))
                    .lineHeight(.multiple(1.1))
                    .letterSpacing(.em(-0.02))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(Selector.type("h2")) {
                $0.fontSize(.rem(1.5))
                    .lineHeight(.multiple(1.2))
                    .letterSpacing(.em(-0.01))
                    .margin(.topHorizontalBottom(.rem(3), .px(0), .rem(1)))
            }
            Rule(Selector.type("h3")) {
                $0.fontSize(.rem(1.0625))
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
        /// The header, the column of the content and the footer.
        public static let frame = W3C.CSS.Stylesheet {
            Rule(
                Selector.class(Class.header),
                Selector.class(Class.main),
                Selector.class(Class.footer)
            ) {
                $0.maxWidth(.rem(text))
                    .marginInline(.auto)
                    .paddingInline(.uniform(.rem(1.25)))
            }
            Rule(Selector.class(Class.wide)) { $0.maxWidth(.rem(wide)) }
            Rule(Selector.class(Class.header)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.double(.rem(0.5), .rem(1.25)))
                    .alignItems(.center)
                    .justifyContent(.spaceBetween)
                    .paddingBlock(.uniform(.rem(1.25)))
                    .fontSize(.px(15))
            }
            Rule(Selector.class(Class.header).descendant(Selector.type("nav"))) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.double(.rem(0.25), .rem(1.25)))
                    .alignItems(.center)
            }
            Rule(Selector.class(Class.header).descendant(Selector.type("a"))) {
                $0.color(.variable(Variable.ink)).textDecoration(.none)
            }
            Rule(
                Selector.class(Class.header).descendant(Selector.type("a").pseudo(.hover)),
                Selector.class(Class.header).descendant(Selector.type("a").attribute("aria-current", .equal, "page"))
            ) { $0.textDecoration(.underline) }
            Rule(Selector.class(Class.mark)) { $0.fontWeight(.number(600)) }
            Rule(Selector.class(Class.person)) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.double(.rem(0.25), .rem(1)))
                    .alignItems(.center)
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.person).descendant(Selector.type("form"))) { $0.margin(.px(0)) }
            Rule(Selector.class(Class.person).descendant(Selector.type("button"))) {
                $0.font(.global(.inherit))
                    .color(.variable(Variable.ink))
                    .background(.none)
                    .border(.init(width: .px(0)))
                    .padding(.px(0))
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.person).descendant(Selector.type("button").pseudo(.hover))) {
                $0.textDecoration(.underline)
            }
            Rule(Selector.class(Class.main)) {
                $0.paddingTop(.rem(2)).paddingBottom(.rem(3))
            }
            Rule(Selector.class(Class.footer)) {
                $0.borderTop(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .paddingTop(.rem(1.25))
                    .paddingBottom(.rem(2.5))
                    .color(.variable(Variable.soft))
                    .fontSize(.px(15))
            }
            Rule(Selector.class(Class.footer).descendant(Selector.type("p"))) {
                $0.display(.flex)
                    .flexWrap(.wrap)
                    .gap(.double(.rem(0.25), .rem(1.25)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(0.5)))
            }
            Rule(Selector.class(Class.footer).descendant(Selector.type("a"))) {
                $0.color(.global(.inherit))
            }
        }
    }

    extension HTML.Site.Sheet {
        /// What a page is built from: a lead, a button, cards, a note, a table and a block of code.
        public static let parts = W3C.CSS.Stylesheet {
            Rule(Selector.class(Class.lead)) {
                $0.fontSize(.rem(1.3125))
                    .lineHeight(.multiple(1.4))
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.soft)) {
                $0.color(.variable(Variable.soft)).fontSize(.px(15))
            }
            Rule(Selector.class(Class.action)) {
                $0.display(.inlineBlock)
                    .font(.global(.inherit))
                    .fontWeight(.number(500))
                    .color(.variable(Variable.onInk))
                    .background(.variable(Variable.ink))
                    .border(.init(width: .px(1), style: .solid, color: .variable(Variable.ink)))
                    .borderRadius(.init(radius: .px(980)))
                    .padding(.verticalHorizontal(.rem(0.55), .rem(1.1)))
                    .margin(.sides(.px(0), .rem(0.5), .rem(0.5), .px(0)))
                    .textDecoration(.none)
                    .cursor(.pointer)
            }
            Rule(Selector.class(Class.action).class(Class.quiet)) {
                $0.color(.variable(Variable.ink))
                    .background(.none)
                    .border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
            }
            Rule(Selector.class(Class.field)) {
                $0.font(.global(.inherit))
                    .color(.variable(Variable.ink))
                    .background(.variable(Variable.page))
                    .border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .borderRadius(.init(radius: .px(980)))
                    .padding(.verticalHorizontal(.rem(0.55), .rem(1.1)))
                    .margin(.sides(.px(0), .rem(0.5), .rem(0.5), .px(0)))
                    .minWidth(.rem(14))
            }
            Rule(Selector.class(Class.cards)) {
                $0.display(.grid)
                    .gridTemplateColumns(.autoFit([.minMax(.rem(16), .fr(1))]))
                    .gap(.rem(1))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
            }
            Rule(Selector.class(Class.card)) {
                $0.background(.variable(Variable.surface))
                    .borderRadius(.init(radius: .px(14)))
                    .padding(.rem(1.25))
            }
            Rule(Selector.class(Class.card).descendant(Selector.type("h3"))) { $0.marginTop(.px(0)) }
            Rule(
                Selector.class(Class.card).child(Selector.pseudo(.lastChild)),
                Selector.class(Class.note).child(Selector.pseudo(.lastChild))
            ) { $0.marginBottom(.px(0)) }
            Rule(Selector.class(Class.note)) {
                $0.border(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                    .borderRadius(.init(radius: .px(14)))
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
                $0.fontSize(.px(15))
                    .fontWeight(.number(500))
                    .color(.variable(Variable.soft))
            }
            Rule(Selector.class(Class.number)) {
                $0.whiteSpace(.nowrap).fontVariantNumeric(.options([.tabularNums]))
            }
            Rule(Selector.class(Class.code)) {
                $0.background(.variable(Variable.surface))
                    .borderRadius(.init(radius: .px(14)))
                    .padding(.verticalHorizontal(.rem(1), .rem(1.25)))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(1)))
                    .overflowX(.auto)
                    .overflowWrap(.normal)
                    .fontSize(.px(14))
                    .lineHeight(.multiple(1.5))
            }
            Rule.media(W3C.CSS.Media.maxWidth(.px(narrow))) {
                Rule(Selector.class(Class.table).descendant(Selector.type("thead"))) { $0.display(.none) }
                Rule(Selector.class(Class.table).descendant(Selector.type("tr"))) {
                    $0.display(.block)
                        .paddingBlock(.uniform(.rem(0.6)))
                        .borderBottom(.init(width: .px(1), style: .solid, color: .variable(Variable.line)))
                }
                Rule(Selector.class(Class.table).descendant(Selector.type("td"))) {
                    $0.display(.block)
                        .padding(.px(0))
                        .border(.init(width: .px(0)))
                }
                Rule(Selector.class(Class.table).descendant(Selector.type("td").pseudo(Selector.Pseudo.Element.before))) {
                    $0.content(.attr(name: "data-head"))
                        .display(.block)
                        .fontSize(.px(13))
                        .color(.variable(Variable.soft))
                }
            }
        }
    }
#endif
