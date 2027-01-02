#if Site
    import HTML
    public import HTML_CSS
    import HTML_Open_Graph
    public import IETF_BCP_47
    import Open_Graph
    import Unicode_CLDR

    extension HTML.Site {
        public struct Document<Head: HTML.View, Content: HTML.View> {
            public let site: HTML.Site
            public let title: String
            public let description: String?
            public let language: IETF.BCP.`47`.Tag
            public let indexing: Indexing
            public let head: Head
            public let content: Content

            public init(
                _ site: HTML.Site,
                title: String,
                description: String? = nil,
                language: IETF.BCP.`47`.Tag,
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
            language: IETF.BCP.`47`.Tag,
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
                HTML.Tag.Element(for: WHATWG.HTML.Head.Element.self) {
                    HTML.meta(charset: "utf-8")
                    HTML.meta(name: .viewport, content: .init(value: site.viewport))
                    if indexing == .noindex {
                        HTML.meta(name: .robots, content: "noindex")
                    }
                    WHATWG.HTML.Title.Element { title }
                    if let description {
                        HTML.meta(name: "description", content: .init(value: description))
                    }
                    if let preview = site.preview {
                        WHATWG.HTML.Meta.Element.ogp(
                            OpenGraph.Object(title: title, kind: .website, images: preview.image.map { [OpenGraph.Image($0)] } ?? [], url: preview.address, description: description ?? preview.description)
                        )
                    }
                    if site.preview?.image != nil {
                        HTML.meta(name: "twitter:card", content: "summary_large_image")
                    }
                    if let preview = site.preview, preview.canonical, indexing == .index {
                        HTML.link(href: .init(value: preview.address.value), rel: .canonical)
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
                HTML.Tag.Element(for: WHATWG.HTML.Body.Element.self) {
                    content
                }
            }
            .attribute("lang", language.value)
            .attribute("dir", Unicode.CLDR.direction(in: language) == .rightToLeft ? "rtl" : "ltr")
        }
    }

    extension HTML.Site.Document: Swift.Equatable where Head: Swift.Equatable, Content: Swift.Equatable {}
    extension HTML.Site.Document: Swift.Hashable where Head: Swift.Hashable, Content: Swift.Hashable {}
#endif
