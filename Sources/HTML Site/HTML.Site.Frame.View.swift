#if Site
    public import HTML_CSS

    extension HTML.Site.Frame {
        /// A page's body inside the frame: the sidebar, then the navigation bar, the content in a column of
        /// the given width and the footer, and after them the finder. The sidebar's row whose address is `current` is marked as the
        /// place the reader is in.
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

    extension HTML.Site.Frame.View {
        /// The element that holds the sidebar and the page.
        public static var id: String { "site-shell" }
    }

    extension HTML.Site.Frame.View: HTML.View {
        public var body: some HTML.View {
            HTML.Site.Frame.Shell(close: frame.sidebar.labels.close) {
                HTML.Site.Sidebar.View(frame.sidebar, current: current, finds: frame.finder != nil)
            } content: {
                HTML.div {
                    HTML.Site.Bar.View(frame.bar)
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
                .class(HTML.Site.Class.page)
            }
            if let finder = frame.finder {
                HTML.Site.Finder.View(finder)
            }
        }
    }
#endif
