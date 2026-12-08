#if CSS
    import CSS
    public import HTML
    public import IETF_RFC_5646

    extension HTML.Site {
        /// The same page in each language it is read in, as a row of links; the language the page is in is marked.
        /// `hook` names an attribute every link carries, for the site's own script.
        public struct Languages: Sendable, Hashable {
            public var ways: [Way]
            public var current: IETF.RFC.`5646`.Tag?
            public var hook: String?

            public init(_ ways: [Way], current: IETF.RFC.`5646`.Tag? = nil, hook: String? = nil) {
                self.ways = ways
                self.current = current
                self.hook = hook
            }
        }
    }

    extension HTML.Site.Languages {
        /// The page in one language: what its link says, where it leads and the language it is in.
        public struct Way: Sendable, Hashable {
            public var label: String
            public var address: String
            public var language: IETF.RFC.`5646`.Tag

            public init(_ label: String, to address: String, in language: IETF.RFC.`5646`.Tag) {
                self.label = label
                self.address = address
                self.language = language
            }
        }
    }

    extension HTML.Site.Languages: HTML.View {
        public var body: some HTML.View {
            HTML.span {
                ways.map { way in
                    HTML.a(href: .init(value: way.address)) { way.label }
                        .attribute("hreflang", way.language.value)
                        .attribute("aria-current", way.language == current ? "true" : nil)
                        .attribute(hook ?? "", hook == nil ? nil : "")
                }
            }
            .class(HTML.Site.Class.languages)
        }
    }
#endif
