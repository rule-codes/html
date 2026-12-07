#if CSS
    import CSS
    public import HTML

    extension HTML.Site.Frame {
        /// A page's body inside the frame: the header, the content in a column of the given width,
        /// and the footer. The link whose address is `current` is marked as the page the reader is on.
        public struct View<Content: HTML.View> {
            public let frame: HTML.Site.Frame
            public let width: HTML.Site.Width
            public let current: String?
            public let content: Content

            public init(
                _ frame: HTML.Site.Frame,
                width: HTML.Site.Width = .text,
                current: String? = nil,
                @HTML.Builder content: () -> Content
            ) {
                self.frame = frame
                self.width = width
                self.current = current
                self.content = content()
            }
        }
    }

    extension HTML.Site.Frame.View: Sendable where Content: Sendable {}

    extension HTML.Site.Frame.View: HTML.View {
        public var body: some HTML.View {
            HTML.header {
                HTML.nav {
                    HTML.a(href: .init(value: frame.mark.address)) { frame.mark.label }
                        .class(HTML.Site.Class.mark)
                    frame.navigation.map { link in
                        HTML.a(href: .init(value: link.address)) { link.label }
                            .attribute("aria-current", link.address == current ? "page" : nil)
                    }
                }
                if let person = frame.person {
                    HTML.div {
                        switch person {
                        case .guest(let entrance):
                            HTML.a(href: .init(value: entrance.address)) { entrance.label }

                        case .member(let member):
                            HTML.span { member.name }
                            HTML.a(href: .init(value: member.account.address)) { member.account.label }
                            HTML.Tag.Element(tag: "form") {
                                member.exit.fields.map { field in
                                    HTML.Tag.Element<Never>(tag: "input")
                                        .attribute("type", "hidden")
                                        .attribute("name", field.name)
                                        .attribute("value", field.value)
                                }
                                HTML.Tag.Element(tag: "button") { member.exit.label }
                                    .attribute("type", "submit")
                            }
                            .attribute("method", "post")
                            .attribute("action", member.exit.action)
                        }
                    }
                    .class(HTML.Site.Class.person)
                }
            }
            .class(width == .wide ? [HTML.Site.Class.header, HTML.Site.Class.wide] : [HTML.Site.Class.header])
            HTML.main { content }
                .class(width == .wide ? [HTML.Site.Class.main, HTML.Site.Class.wide] : [HTML.Site.Class.main])
            HTML.footer {
                if let notice = frame.notice {
                    HTML.p { notice }
                }
                if !frame.footer.isEmpty {
                    HTML.p {
                        frame.footer.map { link in
                            HTML.a(href: .init(value: link.address)) { link.label }
                        }
                    }
                }
            }
            .class(width == .wide ? [HTML.Site.Class.footer, HTML.Site.Class.wide] : [HTML.Site.Class.footer])
        }
    }
#endif
