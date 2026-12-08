#if Site
    public import HTML_CSS

    extension HTML.Site.Menu {
        /// The top of the menu: the address of the person it is drawn for.
        public struct Header: Sendable, Hashable {
            public var address: String

            public init(_ address: String) {
                self.address = address
            }
        }
    }

    extension HTML.Site.Menu.Header: HTML.View {
        public var body: some HTML.View {
            HTML.div { address }.class(HTML.Site.Class.who)
        }
    }
#endif
