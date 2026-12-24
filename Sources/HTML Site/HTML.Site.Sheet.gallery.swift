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
        }
    }
#endif
