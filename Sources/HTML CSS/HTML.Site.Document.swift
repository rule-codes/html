#if CSS
    public import CSS
    import HTML
    public import IETF_RFC_5646

    extension HTML.Site {
        /// A page of the site: the doctype, the root with its language, and a head that holds, in
        /// this order, the character set, the viewport, `noindex` when the page is not indexed, the
        /// title, the description, the page's own head, the icons, the manifest, the theme's head and
        /// the style sheet.
        public struct Document<Head: HTML.View, Content: HTML.View> {
            public let site: HTML.Site
            public let title: String
            public let description: String?
            public let language: IETF.RFC.`5646`.Tag
            public let indexing: Indexing
            public let head: Head
            public let content: Content

            public init(
                _ site: HTML.Site,
                title: String,
                description: String? = nil,
                language: IETF.RFC.`5646`.Tag,
                indexing: Indexing = .index,
                @HTML.Builder head: () -> Head,
                @HTML.Builder content: () -> Content
            ) {
                self.site = site
                self.title = title
                self.description = description
                self.language = language
                self.indexing = indexing
                self.head = head()
                self.content = content()
            }
        }
    }

    extension HTML.Site.Document: Sendable where Head: Sendable, Content: Sendable {}

    extension HTML.Site.Document where Head == HTML.Empty {
        public init(
            _ site: HTML.Site,
            title: String,
            description: String? = nil,
            language: IETF.RFC.`5646`.Tag,
            indexing: Indexing = .index,
            @HTML.Builder content: () -> Content
        ) {
            self.init(site, title: title, description: description, language: language, indexing: indexing, head: { HTML.Empty() }, content: content)
        }
    }

    extension HTML.Site.Document: HTML.View {
        public var body: some HTML.View {
            HTML.Doctype()
            HTML.html {
                HTML.Tag.Element(for: HTML.Head.Element.self) {
                    HTML.meta(charset: "utf-8")
                    HTML.meta(name: .viewport, content: .init(value: site.viewport))
                    if indexing == .noindex {
                        HTML.meta(name: .robots, content: "noindex")
                    }
                    HTML.Title.Element { title }
                    if let description {
                        HTML.meta(name: "description", content: .init(value: description))
                    }
                    head
                    if let icon = site.icon {
                        if let type = icon.type {
                            HTML.link(href: .init(value: icon.address), rel: .icon, type: .init(value: type))
                        } else {
                            HTML.link(href: .init(value: icon.address), rel: .icon)
                        }
                    }
                    if let touchIcon = site.touchIcon {
                        HTML.link(href: .init(value: touchIcon), rel: "apple-touch-icon")
                    }
                    if let manifest = site.manifest {
                        HTML.link(href: .init(value: manifest), rel: .manifest)
                    }
                    HTML.Theme.Head(site.theme)
                    switch site.style {
                    case .link(let address):
                        HTML.link(href: .init(value: address), rel: .stylesheet)

                    case .inline(let text):
                        HTML.Raw("<style>" + text + "</style>")
                    }
                }
                HTML.Tag.Element(for: HTML.Body.Element.self) {
                    content
                }
            }
            .attribute("lang", language.value)
        }
    }

    extension HTML.Site.Document {
        @available(
            *,
            deprecated,
            message: "rewrite: HTML.Site.Document($0, title: $1, description: $2, language: try IETF.RFC.`5646`.Tag($3), indexing: $4 ? .index : .noindex, head: $5, content: $6)"
        )
        public init(
            _ site: HTML.Site,
            title: String,
            description: String? = nil,
            language: String,
            indexed: Bool = true,
            @HTML.Builder head: () -> Head,
            @HTML.Builder content: () -> Content
        ) {
            self.init(
                site,
                title: title,
                description: description,
                language: Self.tag(language),
                indexing: indexed ? .index : .noindex,
                head: head,
                content: content
            )
        }

        @available(*, deprecated, message: "rewrite: $0.indexing == .index")
        public var indexed: Bool { indexing == .index }

        static func tag(_ language: String) -> IETF.RFC.`5646`.Tag {
            do {
                return try IETF.RFC.`5646`.Tag(language)
            } catch {
                preconditionFailure("The language of a page is an RFC 5646 language tag: \(language)")
            }
        }
    }

    extension HTML.Site.Document where Head == HTML.Empty {
        @available(
            *,
            deprecated,
            message: "rewrite: HTML.Site.Document($0, title: $1, description: $2, language: try IETF.RFC.`5646`.Tag($3), indexing: $4 ? .index : .noindex, content: $5)"
        )
        public init(
            _ site: HTML.Site,
            title: String,
            description: String? = nil,
            language: String,
            indexed: Bool = true,
            @HTML.Builder content: () -> Content
        ) {
            self.init(
                site,
                title: title,
                description: description,
                language: Self.tag(language),
                indexing: indexed ? .index : .noindex,
                content: content
            )
        }
    }
#endif
