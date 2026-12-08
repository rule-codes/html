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
        public static let menu = "site-menu"
    }

    extension HTML.Site.Sidebar.View {
        var name: String {
            switch sidebar.person {
            case .member(let member): member.name
            case .guest, nil: sidebar.labels.guest
            }
        }

        var note: String? {
            switch sidebar.person {
            case .member: nil
            case .guest, nil: sidebar.labels.absent
            }
        }
    }

    extension HTML.Site.Sidebar.View: HTML.View {
        public var body: some HTML.View {
            HTML.Site.Sidebar.Column(label: sidebar.labels.name) {
                HTML.Site.Sidebar.Brand(toggle: .init(sidebar.labels.toggle, keys: "⇧⌘S")) {
                    HTML.a(href: .init(value: sidebar.mark.address)) {
                        if let logo = sidebar.logo {
                            HTML.span { logo }.class(HTML.Site.Class.logo)
                        }
                        HTML.span { sidebar.mark.label }.class(HTML.Site.Class.word)
                    }
                    .class(HTML.Site.Class.mark)
                } actions: {
                    if let search = sidebar.search {
                        HTML.a(href: .init(value: search.address)) {
                            HTML.Site.Glyph.glass
                            HTML.Site.Sidebar.Tip(search.label)
                        }
                        .class(HTML.Site.Class.icon)
                        .attribute("data-site-search", "")
                        .attribute("aria-label", search.label)
                    }
                }
                HTML.div {
                    sidebar.rows.map { row in
                        HTML.Site.Sidebar.Row.View(row, current: current)
                    }
                    if let search = sidebar.search {
                        HTML.Site.Sidebar.Row.View(.init(search, glyph: HTML.Site.Glyph.glass, railed: true))
                    }
                }
                .class(HTML.Site.Class.rows)
                if let person = sidebar.person {
                    HTML.Site.Sidebar.Foot(name: name, note: note, label: sidebar.labels.account) {
                        HTML.Site.Glyph.person
                    } aside: {
                        if case .guest(let entrance) = person {
                            HTML.a(href: .init(value: entrance.address)) { entrance.label }
                                .class(HTML.Site.Class.pill)
                        }
                    } menu: {
                        if case .member(let member) = person {
                            HTML.div { member.name }.class(HTML.Site.Class.who)
                            HTML.hr()
                            HTML.a(href: .init(value: member.account.address)) { member.account.label }
                        }
                        if let themes = sidebar.themes {
                            HTML.div { themes }.class(HTML.Site.Class.prefs)
                        }
                        sidebar.menu.map { link in
                            HTML.a(href: .init(value: link.address)) { link.label }
                        }
                        if !sidebar.menu.isEmpty || sidebar.themes != nil {
                            HTML.hr()
                        }
                        switch person {
                        case .guest(let entrance):
                            HTML.a(href: .init(value: entrance.address)) {
                                HTML.Site.Glyph.person
                                entrance.label
                            }

                        case .member(let member):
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
                }
            }
        }
    }
#endif
