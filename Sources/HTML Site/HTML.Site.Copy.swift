#if Site
    public import Cardinal
    public import HTML_CSS

    extension HTML.Site {
        public struct Copy: Sendable, Hashable {
            public var id: String
            public var text: String
            public var label: String
            public var done: String
            public var milliseconds: Cardinal

            public init(id: String, text: String, label: String, done: String, milliseconds: Cardinal = 2000) {
                self.id = id
                self.text = text
                self.label = label
                self.done = done
                self.milliseconds = milliseconds
            }
        }
    }
#endif
