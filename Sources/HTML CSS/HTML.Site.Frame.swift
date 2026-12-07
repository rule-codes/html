#if CSS
    import CSS

    extension HTML.Site {
        /// What surrounds the content of every page of one site: the mark that leads home, the links
        /// of the header, the person the page is drawn for, and the footer's notice and links.
        ///
        /// A product that draws pages for a site it does not own takes a frame as a value, so its
        /// pages stand in that site's header and footer.
        public struct Frame: Sendable, Hashable {
            public var mark: HTML.Site.Link
            public var navigation: [HTML.Site.Link]
            public var person: HTML.Site.Person?
            public var notice: String?
            public var footer: [HTML.Site.Link]

            public init(
                mark: HTML.Site.Link,
                navigation: [HTML.Site.Link] = [],
                person: HTML.Site.Person? = nil,
                notice: String? = nil,
                footer: [HTML.Site.Link] = []
            ) {
                self.mark = mark
                self.navigation = navigation
                self.person = person
                self.notice = notice
                self.footer = footer
            }
        }
    }
#endif
