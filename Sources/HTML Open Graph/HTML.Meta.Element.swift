#if OgpMeOpenGraph
    public import HTML_Render
    public import HTML
    public import Ogp_Open_Graph

    extension HTML.Meta.Element {
        /// One Open Graph meta element: `<meta property="og:title" content="…">`.
        ///
        /// The `property` and the `content` are the pair's, each escaped like any attribute value.
        public static func ogp(_ pair: Ogp.OpenGraph.Pair) -> Self {
            Self(property: .init(value: pair.property), content: .init(value: pair.content))
        }

        /// The Open Graph meta elements of an object, one for each of `Ogp.OpenGraph.Object.pairs`.
        ///
        /// The elements keep the order of `pairs`, which is the protocol's: a structured property,
        /// such as `og:image:width`, `og:image:alt` or `og:locale:alternate`, comes after its
        /// parent.
        @HTML.Builder
        public static func ogp(_ object: Ogp.OpenGraph.Object) -> some HTML.View {
            for pair in object.pairs {
                Self.ogp(pair)
            }
        }
    }
#endif
