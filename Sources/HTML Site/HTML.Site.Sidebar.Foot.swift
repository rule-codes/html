#if Site
    public import HTML_CSS

    extension HTML.Site.Sidebar {
        /// The foot of the sidebar: the person the page is drawn for, as a button that opens that person's
        /// menu, what stands beside it, and the menu.
        public struct Foot<Avatar: HTML.View, Aside: HTML.View, Menu: HTML.View> {
            public let name: String
            public let note: String?
            public let label: String
            public let avatar: Avatar
            public let aside: Aside
            public let menu: Menu

            public init(
                name: String,
                note: String? = nil,
                label: String,
                @HTML.Builder avatar: () -> Avatar,
                @HTML.Builder aside: () -> Aside,
                @HTML.Builder menu: () -> Menu
            ) {
                self.name = name
                self.note = note
                self.label = label
                self.avatar = avatar()
                self.aside = aside()
                self.menu = menu()
            }
        }
    }

    extension HTML.Site.Sidebar.Foot: Sendable where Avatar: Sendable, Aside: Sendable, Menu: Sendable {}

    extension HTML.Site.Sidebar.Foot: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.button {
                    HTML.span { avatar }
                        .class(HTML.Site.Class.avatar)
                        .attribute("aria-hidden", "true")
                    HTML.span {
                        HTML.b { name }
                        if let note {
                            HTML.small { note }
                        }
                    }
                }
                .class(HTML.Site.Class.account)
                .attribute("type", "button")
                .attribute("popovertarget", HTML.Site.Sidebar.View.menu)
                .attribute("aria-label", label)
                aside
                HTML.div { menu }
                    .class(HTML.Site.Class.menu)
                    .attribute("id", HTML.Site.Sidebar.View.menu)
                    .attribute("popover", "")
            }
            .class(HTML.Site.Class.foot)
        }
    }
#endif
