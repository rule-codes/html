#if Site
    public import HTML_CSS

    extension HTML.Site.Copy {
        public struct View: Sendable {
            public let copy: HTML.Site.Copy

            public init(_ copy: HTML.Site.Copy) {
                self.copy = copy
            }
        }
    }

    extension HTML.Site.Copy.View: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element(for: WHATWG.HTML.Input.Element.self) { HTML.Empty() }
                .attribute("type", "text")
                .attribute("id", copy.id)
                .attribute("value", copy.text)
                .attribute("readonly", "")
                .attribute("aria-label", copy.label)
            HTML.Site.Copy.Button(.input(id: copy.id), label: copy.label, done: copy.done, milliseconds: copy.milliseconds)
            HTML.script { HTML.Site.Copy.Script.source }
        }
    }

    extension HTML.Site.Copy.View: Swift.Equatable {}
    extension HTML.Site.Copy.View: Swift.Hashable {}
#endif
