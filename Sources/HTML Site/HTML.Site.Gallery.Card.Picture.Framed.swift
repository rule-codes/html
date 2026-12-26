#if Site
    import HTML

    extension HTML.Site.Gallery.Card.Picture {
        struct Framed: Sendable {
            let address: String
        }
    }

    extension HTML.Site.Gallery.Card.Picture.Framed: HTML.View {
        var body: some HTML.View {
            HTML.div {
                HTML.img()
                    .attribute("src", address)
                    .attribute("alt", "")
                    .attribute("loading", "lazy")
            }
            .class(HTML.Site.Class.frame)
            .class(HTML.Site.Class.pictured)
            .attribute("aria-hidden", "true")
        }
    }
#endif
