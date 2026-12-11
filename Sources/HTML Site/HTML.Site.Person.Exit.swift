#if Site
    public import HTML_CSS

    extension HTML.Site.Person {
        public struct Exit: Sendable, Hashable {
            public var label: String
            public var action: String
            public var fields: [HTML.Site.Field]

            public init(_ label: String, action: String, fields: [HTML.Site.Field] = []) {
                self.label = label
                self.action = action
                self.fields = fields
            }
        }
    }
#endif
