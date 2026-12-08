#if Site
    public import HTML_CSS
    import HTML_SVG

    extension HTML.Site.Finder {
        /// The finder as a page holds it: the dialog, closed, and its script.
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
                    HTML.Tag.Element(for: HTML.Input.Element.self) { HTML.Empty() }
                        .attribute("type", "search")
                        .attribute("name", finder.field)
                        .attribute("role", "combobox")
                        .attribute("aria-label", finder.labels.placeholder)
                        .attribute("aria-controls", "site-finder-list")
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
                HTML.div { HTML.Empty() }
                    .class(HTML.Site.Class.fbody)
                    .attribute("id", "site-finder-list")
                    .attribute("role", "listbox")
                    .attribute("aria-label", finder.labels.name)
                    .attribute("data-src", finder.source)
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
#endif
