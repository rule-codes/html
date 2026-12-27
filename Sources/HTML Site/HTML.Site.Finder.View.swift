#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Finder {
        public struct View: Sendable {
            public let finder: HTML.Site.Finder

            public init(_ finder: HTML.Site.Finder) {
                self.finder = finder
            }
        }
    }

    extension HTML.Site.Finder.View: HTML.View {
        public var body: some HTML.View {
            HTML.dialog {
                HTML.form {
                    HTML.Site.Glyph.glass
                    HTML.Tag.Element(for: WHATWG.HTML.Input.Element.self) { HTML.Empty() }
                        .attribute("type", "search")
                        .attribute("name", finder.field)
                        .attribute("role", "combobox")
                        .attribute("aria-label", finder.labels.placeholder)
                        .attribute("aria-controls", HTML.Site.Finder.list)
                        .attribute("aria-expanded", "false")
                        .attribute("aria-autocomplete", "list")
                        .attribute("autocomplete", "off")
                        .attribute("spellcheck", "false")
                        .attribute("placeholder", finder.labels.placeholder)
                        .attribute("value", finder.value.isEmpty ? nil : finder.value)
                    finder.kept
                    HTML.button { HTML.Site.Glyph.close }
                        .class(HTML.Site.Class.fclose)
                        .attribute("type", "button")
                        .attribute("aria-label", finder.labels.close)
                }
                .class(HTML.Site.Class.fhead)
                .attribute("method", "get")
                .attribute("action", finder.action)
                .attribute("role", "search")
                HTML.div {
                    if let recent = finder.recent {
                        HTML.Site.Finder.Heading(recent)
                            .class(HTML.Site.Class.frecent)
                            .attribute("hidden", "")
                    }
                    HTML.p { HTML.Empty() }
                        .class(HTML.Site.Class.fline)
                        .attribute("hidden", "")
                    HTML.div { HTML.Empty() }
                        .attribute("id", HTML.Site.Finder.list)
                        .attribute("role", "listbox")
                        .attribute("aria-labelledby", HTML.Site.Finder.id)
                    HTML.p { HTML.Empty() }
                        .class(HTML.Site.Class.fnone)
                        .attribute("data-unavailable", finder.labels.unavailable)
                        .attribute("hidden", "")
                    HTML.div { HTML.Empty() }
                        .class(HTML.Site.Class.fbefore)
                }
                .class(HTML.Site.Class.fbody)
                .attribute("data-src", finder.source)
                HTML.div { HTML.Empty() }
                    .class(HTML.Site.Class.unseen)
                    .attribute("role", "status")
                HTML.div {
                    HTML.span {
                        HTML.kbd { "↑" }
                        " "
                        HTML.kbd { "↓" }
                        " \(finder.labels.move)"
                    }
                    HTML.span {
                        HTML.kbd { "↩" }
                        " \(finder.labels.open)"
                    }
                    HTML.span {
                        HTML.kbd { "esc" }
                        " \(finder.labels.shut)"
                    }
                }
                .class(HTML.Site.Class.fkeys)
            }
            .class(HTML.Site.Class.finder)
            .attribute("id", HTML.Site.Finder.id)
            .attribute("aria-label", finder.labels.name)
            HTML.script { HTML.Site.Finder.Script.source }
        }
    }

    extension HTML.Site.Finder.View: Swift.Equatable {}
    extension HTML.Site.Finder.View: Swift.Hashable {}
#endif
