#if GoogleRobotsMetaTag
    public import Google_Robots_Meta_Tag
    public import HTML_Rendering
    public import HTML_Standard

    extension HTML.Meta.Element {
        /// Google's robots meta element: `<meta name="robots" content="noindex, nofollow">`.
        ///
        /// The `name` is the tag's crawler, such as `googlebot`, or `robots` when the tag names
        /// no crawler. The `content` is the tag's directives, comma-separated, as
        /// `Google.Robots.Meta.Tag.content` writes them.
        public static func robots(_ tag: Google.Robots.Meta.Tag) -> Self {
            Self(name: .init(value: tag.name), content: .init(value: tag.content))
        }
    }
#endif
