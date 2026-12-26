#if Site
    import CSS
    import HTML

    extension HTML.Site.Gallery.Card.Picture {
        struct Listed: Sendable {
            let code: HTML.Site.Code
        }
    }

    extension HTML.Site.Gallery.Card.Picture.Listed: HTML.View {
        var body: some HTML.View {
            HTML.pre {
                HTML.code {
                    if let lines = code.lines {
                        HTML.Site.Code.runs(lines).map(HTML.Site.Code.Run.init)
                    } else {
                        code.text
                    }
                }
            }
            .class(HTML.Site.Class.frame)
            .attribute("aria-hidden", "true")
        }
    }
#endif
