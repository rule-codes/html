#if Site
    public import HTML_CSS

    extension HTML.Site.Menu {
        /// One entry a site puts in the menu between the person's address and the way in or out.
        public enum Entry: Sendable, Hashable {
            case item(Item)
            case divider
            case submenu(Submenu)
        }
    }

    extension HTML.Site.Menu.Entry: HTML.View {
        public var body: some HTML.View {
            switch self {
            case .item(let item): item
            case .divider: HTML.Site.Menu.Divider()
            case .submenu(let submenu): submenu
            }
        }
    }
#endif
