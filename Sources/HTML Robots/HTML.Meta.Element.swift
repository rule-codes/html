#if GoogleRobotsMetaTag
    public import Google_Robots_Meta_Tag
    public import HTML_Render
    public import HTML

    extension HTML.Meta.Element {
        public static func robots(_ tag: Google.Robots.Meta.Tag) -> Self {
            Self(name: .init(value: tag.name), content: .init(value: tag.content))
        }
    }
#endif
