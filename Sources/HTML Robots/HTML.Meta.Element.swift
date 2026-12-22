#if GoogleRobotsMetaTag
    public import Google_Robots_Meta_Tag
    public import WHATWG_HTML_Render
    public import HTML

    extension HTML.Meta.Element {
        public static func robots(_ tag: Google.RobotsMetaTag) -> Self {
            Self(name: .init(value: tag.name), content: .init(value: tag.content))
        }
    }
#endif
