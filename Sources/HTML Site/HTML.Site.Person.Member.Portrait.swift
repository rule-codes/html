#if Site
    public import HTML_CSS

    extension HTML.Site.Person.Member {
        struct Portrait: Sendable {
            let member: HTML.Site.Person.Member

            init(_ member: HTML.Site.Person.Member) {
                self.member = member
            }
        }
    }

    extension HTML.Site.Person.Member.Portrait: HTML.View {
        var body: some HTML.View {
            if let picture = member.picture {
                HTML.Tag.Element(for: WHATWG.HTML.Image.Element.self) { HTML.Empty() }
                    .attribute("src", picture)
                    .attribute("alt", "")
                    .attribute("referrerpolicy", "no-referrer")
            } else {
                HTML.Text(member.name.prefix(1).uppercased())
            }
        }
    }
#endif
