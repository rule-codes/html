#if Site
    public import HTML_CSS
    public import IETF_BCP_47

    extension HTML.Site {
        public struct Page<Content: HTML.View> {
            public let setting: HTML.Site.Setting
            public let title: String
            public let language: IETF.BCP.`47`.Tag
            public let current: String?
            public let tabs: [HTML.Site.Link]
            public let width: HTML.Site.Width
            public let content: Content

            public init(
                _ setting: HTML.Site.Setting,
                title: String,
                language: IETF.BCP.`47`.Tag,
                current: String? = nil,
                tabs: [HTML.Site.Link] = [],
                width: HTML.Site.Width = .wide,
                @HTML.Builder content: () -> Content
            ) {
                self.setting = setting
                self.title = title
                self.language = language
                self.current = current
                self.tabs = tabs
                self.width = width
                self.content = content()
            }
        }
    }

    extension HTML.Site.Page: Sendable where Content: Sendable {}

    extension HTML.Site.Page: HTML.View {
        public var body: some HTML.View {
            HTML.Site.Document(
                setting.site,
                title: "\(title) · \(setting.frame.sidebar.mark.label)",
                language: language
            ) {
                HTML.Site.Frame.View(setting.frame, width: width, current: current) {
                    if !tabs.isEmpty {
                        HTML.Site.Chips(tabs, current: current)
                    }
                    HTML.h1 { title }
                    content
                }
            }
        }
    }

    extension HTML.Site.Page: Swift.Equatable where Content: Swift.Equatable {}
    extension HTML.Site.Page: Swift.Hashable where Content: Swift.Hashable {}
#endif
