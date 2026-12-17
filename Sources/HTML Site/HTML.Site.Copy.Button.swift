#if Site
    public import Cardinal
    public import HTML_CSS

    extension HTML.Site.Copy {
        public struct Button: Sendable, Hashable {
            public var source: Source
            public var label: String
            public var done: String
            public var milliseconds: Cardinal

            public init(_ source: Source, label: String, done: String, milliseconds: Cardinal = 2000) {
                self.source = source
                self.label = label
                self.done = done
                self.milliseconds = milliseconds
            }
        }
    }

    extension HTML.Site.Copy.Button: HTML.View {
        public var body: some HTML.View {
            HTML.button { label }
                .attribute("type", "button")
                .attribute(HTML.Site.Copy.Hook.name, "")
                .attribute(HTML.Site.Copy.Hook.text, text)
                .attribute(HTML.Site.Copy.Hook.source, input)
                .attribute(HTML.Site.Copy.Hook.done, done)
                .attribute(HTML.Site.Copy.Hook.milliseconds, "\(milliseconds)")
        }

        private var text: String? {
            if case .text(let text) = source { text } else { nil }
        }

        private var input: String? {
            if case .input(let id) = source { id } else { nil }
        }
    }
#endif
