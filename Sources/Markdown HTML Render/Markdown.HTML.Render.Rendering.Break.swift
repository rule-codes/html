#if Markdown
    extension Markdown.HTML.Render.Rendering {
        public struct Break: Sendable {
            public var line: Line
            public var thematic: Thematic

            public init(
                line: Line = .default,
                thematic: Thematic = .default
            ) {
                self.line = line
                self.thematic = thematic
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Break {
        public static var `default`: Self { .init() }
    }
#endif
