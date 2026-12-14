#if Site
    public import HTML_CSS

    extension HTML.Site {
        public struct Slides: Sendable, Hashable {
            public let slides: [Slide]
            public let copy: String?
            public let copied: String
            public let previous: String
            public let next: String

            public init(_ slides: [Slide], copy: String? = nil, copied: String = "Copied", previous: String, next: String) {
                self.slides = slides
                self.copy = copy
                self.copied = copied
                self.previous = previous
                self.next = next
            }
        }
    }

    extension HTML.Site.Slides: HTML.View {
        public var body: some HTML.View {
            HTML.Site.Scroller(
                slides.map { Shown(slide: $0, copy: copy, copied: copied) },
                previous: previous,
                next: next
            )
        }
    }
#endif
