#if OpenGraph
    public import WHATWG_HTML_Render
    public import HTML
    public import Open_Graph

    extension HTML.Meta.Element {
        public static func ogp(_ pair: OpenGraph.Pair) -> Self {
            Self(property: .init(value: pair.property), content: .init(value: pair.content))
        }

        @HTML.Builder
        public static func ogp(_ object: OpenGraph.Object) -> some HTML.View {
            for pair in object.pairs {
                Self.ogp(pair)
            }
        }
    }
#endif
