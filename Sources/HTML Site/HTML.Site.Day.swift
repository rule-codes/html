#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Day<Content: HTML.View> {
            public let name: String
            public let content: Content

            public init(_ name: String, @HTML.Builder content: () -> Content) {
                self.name = name
                self.content = content()
            }
        }
    }

    extension HTML.Site.Day: Sendable where Content: Sendable {}

    extension HTML.Site.Day: HTML.View {
        public var body: some HTML.View {
            HTML.section {
                HTML.h3 { name }.class(HTML.Site.Class.dayname)
                content
            }
            .class(HTML.Site.Class.day)
        }
    }
#endif
