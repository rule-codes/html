#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Sidebar {
        /// The sidebar as a page shows it. The row whose address is `current` is marked as the place the reader is in.
        public struct View: Sendable {
            public let sidebar: HTML.Site.Sidebar
            public let current: String?

            public init(_ sidebar: HTML.Site.Sidebar, current: String? = nil) {
                self.sidebar = sidebar
                self.current = current
            }
        }
    }

    extension HTML.Site.Sidebar.View {
        /// The element the navigation bar's button and the sidebar's own button control.
        public static let id = "site-side"
        /// The person's menu, which the button at the sidebar's foot opens.
        static let menu = "site-menu"
    }

    extension HTML.Site.Sidebar.View: HTML.View {
        public var body: some HTML.View {
            HTML.nav {
                HTML.div {
                    HTML.a(href: .init(value: sidebar.mark.address)) { sidebar.mark.label }
                        .class(HTML.Site.Class.mark)
                    HTML.button { HTML.Site.Glyph.side }
                        .class(HTML.Site.Class.icon)
                        .attribute("type", "button")
                        .attribute("data-site-side", "")
                        .attribute("aria-label", sidebar.labels.toggle)
                        .attribute("title", sidebar.labels.toggle)
                        .attribute("aria-controls", Self.id)
                        .attribute("aria-expanded", "true")
                        .attribute("aria-keyshortcuts", "Meta+Shift+S Control+Shift+S")
                }
                .class(HTML.Site.Class.brand)
                HTML.div {
                    sidebar.rows.map { row in
                        HTML.a(href: .init(value: row.link.address)) {
                            row.glyph
                            HTML.span { row.link.label }
                        }
                        .class(row.link.address == current ? [HTML.Site.Class.row, HTML.Site.Class.on] : [HTML.Site.Class.row])
                        .attribute("aria-current", row.link.address == current ? "page" : nil)
                    }
                }
                .class(HTML.Site.Class.rows)
                if let person = sidebar.person {
                    HTML.div {
                        HTML.button {
                            HTML.span { HTML.Site.Glyph.person }
                                .class(HTML.Site.Class.avatar)
                                .attribute("aria-hidden", "true")
                            HTML.span {
                                switch person {
                                case .guest:
                                    HTML.b { sidebar.labels.guest }
                                    HTML.small { sidebar.labels.absent }

                                case .member(let member):
                                    HTML.b { member.name }
                                }
                            }
                        }
                        .class(HTML.Site.Class.account)
                        .attribute("type", "button")
                        .attribute("popovertarget", Self.menu)
                        .attribute("aria-label", sidebar.labels.account)
                        if case .guest(let entrance) = person {
                            HTML.a(href: .init(value: entrance.address)) { entrance.label }
                                .class(HTML.Site.Class.pill)
                        }
                        HTML.div {
                            switch person {
                            case .guest(let entrance):
                                sidebar.menu.map { link in
                                    HTML.a(href: .init(value: link.address)) { link.label }
                                }
                                if !sidebar.menu.isEmpty {
                                    HTML.hr()
                                }
                                HTML.a(href: .init(value: entrance.address)) {
                                    HTML.Site.Glyph.person
                                    entrance.label
                                }

                            case .member(let member):
                                HTML.div { member.name }.class(HTML.Site.Class.who)
                                HTML.hr()
                                HTML.a(href: .init(value: member.account.address)) { member.account.label }
                                sidebar.menu.map { link in
                                    HTML.a(href: .init(value: link.address)) { link.label }
                                }
                                HTML.hr()
                                HTML.Tag.Element(tag: "form") {
                                    member.exit.fields.map { field in
                                        HTML.Tag.Element<Never>(tag: "input")
                                            .attribute("type", "hidden")
                                            .attribute("name", field.name)
                                            .attribute("value", field.value)
                                    }
                                    HTML.Tag.Element(tag: "button") {
                                        HTML.Site.Glyph.leave
                                        member.exit.label
                                    }
                                    .class(HTML.Site.Class.out)
                                    .attribute("type", "submit")
                                }
                                .attribute("method", "post")
                                .attribute("action", member.exit.action)
                            }
                        }
                        .class(HTML.Site.Class.menu)
                        .attribute("id", Self.menu)
                        .attribute("popover", "")
                    }
                    .class(HTML.Site.Class.foot)
                }
            }
            .class(HTML.Site.Class.side)
            .attribute("id", Self.id)
            .attribute("aria-label", sidebar.labels.name)
        }
    }
#endif
