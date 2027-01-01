#if Site
    public import CSS
    public import HTML

    extension HTML.Site.Sheet {
        public static let gallery = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.gallery)) {
                $0.display(.grid)
                    .gridTemplateColumns(.autoFill([.minMax(.px(256), .fr(1))]))
                    .gap(.double(.px(28), .px(16)))
                    .listStyle(.none)
                    .margin(.topHorizontalBottom(.px(0), .px(0), .rem(2)))
                    .padding(.px(0))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.gallery).child(W3C.CSS.Selector.type("li"))) { $0.minWidth(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.tile)) {
                $0.display(.grid)
                    .gap(.px(4))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .textDecoration(.none)
                    .borderRadius(.init(radius: .px(Corner.card)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.tile).child(W3C.CSS.Selector.type("strong"))) {
                $0.fontSize(.px(Size.body)).lineHeight(.multiple(1.35)).fontWeight(.number(600))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.frame)) {
                $0.aspectRatio(.ratio(.init(width: 16, height: 9)))
                    .minWidth(.px(0))
                    .margin(.topHorizontalBottom(.px(0), .px(0), .px(6)))
                    .padding(.px(16))
                    .overflow(.hidden)
                    .borderRadius(.init(radius: .px(Corner.card)))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .fontSize(.px(Size.caption))
                    .lineHeight(.multiple(1.55))
                    .whiteSpace(.pre)
                    .overflowWrap(.normal)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.tile).pseudo(.hover).child(W3C.CSS.Selector.class(HTML.Site.Class.frame)),
                W3C.CSS.Selector.class(HTML.Site.Class.tile).pseudo(.focusVisible).child(W3C.CSS.Selector.class(HTML.Site.Class.frame))
            ) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.about)) {
                $0.maxHeight(.em(2.8))
                    .overflow(.hidden)
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(Size.small))
                    .lineHeight(.multiple(1.4))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.frame).class(HTML.Site.Class.lettered)) {
                $0.display(.grid).alignContent(.center).justifyItems(.center).gap(.px(4)).whiteSpace(.normal).overflowWrap(.anywhere).textAlign(.center)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.above)) {
                $0.color(.variable(HTML.Theme.Variable.soft)).fontSize(.px(Size.small))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.below)) {
                $0.color(.variable(HTML.Theme.Variable.ink)).fontSize(.rem(1.75)).lineHeight(.multiple(1.15)).fontWeight(.number(600))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.frame).class(HTML.Site.Class.pictured)) { $0.padding(.px(0)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.pictured).child(W3C.CSS.Selector.type("img"))) {
                $0.display(.block).width(.percent(100)).height(.percent(100)).objectFit(.cover)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.paged)) { $0.margin(.topHorizontalBottom(.px(0), .px(0), .rem(2))) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.paged).child(W3C.CSS.Selector.class(HTML.Site.Class.gallery))) { $0.marginBottom(.rem(1)) }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.next),
                W3C.CSS.Selector.class(HTML.Site.Class.all)
            ) {
                $0.display(.inlineBlock)
                    .padding(.verticalHorizontal(.px(8), .px(18)))
                    .borderRadius(.init(radius: .px(Corner.pill)))
                    .background(.variable(HTML.Theme.Variable.surface))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.px(14))
                    .fontWeight(.number(500))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.next).pseudo(.hover),
                W3C.CSS.Selector.class(HTML.Site.Class.all).pseudo(.hover)
            ) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.shelf)) { $0.margin(.topHorizontalBottom(.px(0), .px(0), .rem(2.5))) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.shelf).child(W3C.CSS.Selector.class(HTML.Site.Class.gallery))) { $0.marginBottom(.rem(1)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.tally)) {
                $0.color(.variable(HTML.Theme.Variable.soft)).fontWeight(.number(400)).fontVariantNumeric(.options([.tabularNums]))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.filters)) {
                $0.position(.relative).margin(.topHorizontalBottom(.px(0), .px(0), .rem(1.5)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.strip)) {
                $0.display(.flex).alignItems(.center).gap(.px(8)).overflowX(.auto).padding(.px(4))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.strip).child(W3C.CSS.Selector.class(HTML.Site.Class.chips))) {
                $0.flexWrap(.nowrap).margin(.px(0)).whiteSpace(.nowrap)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.choosers)) {
                $0.display(.flex).gap(.px(4)).marginLeft(.auto).whiteSpace(.nowrap)
            }
            W3C.CSS.Rule.media(W3C.CSS.Media.minWidth(.px(narrow + 1))) {
                W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.strip), W3C.CSS.Selector.class(HTML.Site.Class.strip).child(W3C.CSS.Selector.class(HTML.Site.Class.chips))) {
                    $0.flexWrap(.wrap)
                }
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chooser).child(W3C.CSS.Selector.type("summary"))) {
                $0.padding(.verticalHorizontal(.px(6), .px(10)))
                    .borderRadius(.init(radius: .px(Corner.pill)))
                    .color(.variable(HTML.Theme.Variable.soft))
                    .fontSize(.px(Size.small))
                    .lineHeight(.px(20))
                    .cursor(.pointer)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.chooser).child(W3C.CSS.Selector.type("summary").pseudo(.hover)),
                W3C.CSS.Selector.class(HTML.Site.Class.chooser).attribute("open").child(W3C.CSS.Selector.type("summary"))
            ) { $0.background(.variable(HTML.Theme.Variable.deep)).color(.variable(HTML.Theme.Variable.ink)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chooser).child(W3C.CSS.Selector.type("ul"))) {
                $0.position(.absolute)
                    .top(.percent(100))
                    .right(.px(0))
                    .zIndex(20)
                    .minWidth(.rem(12))
                    .maxWidth(.percent(100))
                    .maxHeight(.rem(20))
                    .overflow(.auto)
                    .margin(.px(0))
                    .padding(.px(6))
                    .listStyle(.none)
                    .borderRadius(.init(radius: .px(Corner.card)))
                    .background(.variable(HTML.Theme.Variable.raised))
                    .boxShadow(.shadow(.init(offsetX: .px(0), offsetY: .px(8), blurRadius: .px(24), color: .rgba(red: 0, green: 0, blue: 0, alpha: 0.2))))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.chooser).descendant(W3C.CSS.Selector.type("a"))) {
                $0.display(.block)
                    .padding(.verticalHorizontal(.px(6), .px(10)))
                    .borderRadius(.init(radius: .px(Corner.control)))
                    .color(.variable(HTML.Theme.Variable.ink))
                    .fontSize(.px(14))
                    .textDecoration(.none)
            }
            W3C.CSS.Rule(
                W3C.CSS.Selector.class(HTML.Site.Class.chooser).descendant(W3C.CSS.Selector.type("a").pseudo(.hover)),
                W3C.CSS.Selector.class(HTML.Site.Class.chooser).descendant(W3C.CSS.Selector.type("a").attribute("aria-current", .equal, "true"))
            ) { $0.background(.variable(HTML.Theme.Variable.deep)) }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.counts)) {
                $0.display(.flex).flexWrap(.wrap).gap(.double(.px(12), .px(32))).margin(.topHorizontalBottom(.px(0), .px(0), .rem(1.5)))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.counts).child(W3C.CSS.Selector.type("div"))) {
                $0.display(.flex).flexDirection(.columnReverse)
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.counts).descendant(W3C.CSS.Selector.type("dt"))) {
                $0.color(.variable(HTML.Theme.Variable.soft)).fontSize(.px(Size.small))
            }
            W3C.CSS.Rule(W3C.CSS.Selector.class(HTML.Site.Class.counts).descendant(W3C.CSS.Selector.type("dd"))) {
                $0.margin(.px(0)).fontSize(.rem(1.5)).fontWeight(.number(600)).fontVariantNumeric(.options([.tabularNums]))
            }
        }
    }
#endif
