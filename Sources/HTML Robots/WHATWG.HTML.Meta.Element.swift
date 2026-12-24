#if GoogleRobotsMetaTag
    public import Google_Robots_Meta_Tag
    public import HTML

    extension WHATWG.HTML.Meta.Element {
        public static func robots(_ tag: Google.RobotsMetaTag) -> Self {
            Self(name: .init(value: tag.name), content: .init(value: tag.content))
        }
    }
#endif
