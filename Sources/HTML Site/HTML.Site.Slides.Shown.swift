#if Site
    import HTML_CSS

    extension HTML.Site.Slides {
        struct Shown: Sendable {
            let slide: Slide
            let copy: String?
            let copied: String
        }
    }

    extension HTML.Site.Slides.Shown: HTML.View {
        var body: some HTML.View {
            HTML.figure {
                HTML.figcaption {
                    HTML.a(href: .init(value: slide.address)) { slide.title }
                }
                HTML.Site.Code(slide.code, lines: slide.lines, copy: copy, copied: copied)
            }
            .class(HTML.Site.Class.slide)
        }
    }
#endif
