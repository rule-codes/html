#if Site
    public import HTML_CSS

    extension HTML.Site.Menu {
        /// The bottom of the menu: the way in for a guest, or the way out for a signed-in person. `hook`
        /// names an attribute the site's own script looks for on the way in.
        public struct Way: Sendable, Hashable {
            public var person: HTML.Site.Person
            public var hook: String?

            public init(_ person: HTML.Site.Person, hook: String? = nil) {
                self.person = person
                self.hook = hook
            }
        }
    }

    extension HTML.Site.Menu.Way: HTML.View {
        public var body: some HTML.View {
            switch person {
            case .guest(let entrance):
                HTML.Site.Menu.Item(entrance, glyph: HTML.Site.Glyph.person, hook: hook)

            case .member(let member):
                HTML.Tag.Element(tag: "form") {
                    member.exit.fields
                    HTML.Tag.Element(tag: "button") {
                        HTML.Site.Glyph.leave
                        member.exit.label
                    }
                    .class(HTML.Site.Class.out)
                    .attribute("type", "submit")
                }
                .attribute("method", "post")
                .attribute("action", member.exit.action)
            }
        }
    }
#endif
