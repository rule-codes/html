#if OgpMeOpenGraph
    public import HTML_Render
    public import HTML
    public import Ogp_Open_Graph

    extension HTML.Meta.Element {
        public static func ogp(_ pair: Ogp.OpenGraph.Pair) -> Self {
            Self(property: .init(value: pair.property), content: .init(value: pair.content))
        }

        @HTML.Builder
        public static func ogp(_ object: Ogp.OpenGraph.Object) -> some HTML.View {
            for pair in object.pairs {
                Self.ogp(pair)
            }
        }
    }
#endif
