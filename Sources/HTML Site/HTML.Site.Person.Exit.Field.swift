#if Site
    public import HTML_CSS

    extension HTML.Site.Person.Exit {
        /// One hidden field of the form: its name and its value.
        public struct Field: Sendable, Hashable {
            public var name: String
            public var value: String

            public init(name: String, value: String) {
                self.name = name
                self.value = value
            }
        }
    }
#endif
