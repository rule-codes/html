#if Markdown
    import HTML_Render

    extension Markdown.HTML.Render {
        @resultBuilder
        public struct Builder {
            public static func buildArray(_ components: [[String]]) -> [String] {
                return components.flatMap { $0 }
            }

            public static func buildBlock() -> [String] {
                return []
            }

            public static func buildBlock(_ components: String...) -> [String] {
                return components
            }

            public static func buildBlock(_ components: [String]...) -> [String] {
                return components.flatMap { $0 }
            }

            public static func buildEither(first component: [String]) -> [String] {
                return component
            }

            public static func buildEither(second component: [String]) -> [String] {
                return component
            }

            public static func buildExpression(_ expression: String) -> [String] {
                return [expression]
            }

            public static func buildExpression(_ expression: [String]) -> [String] {
                return expression
            }

            public static func buildExpression(_ expression: [[String]]) -> [String] {
                return expression.flatMap { $0 }
            }

            public static func buildOptional(_ component: [String]?) -> [String] {
                return component ?? []
            }

            public static func buildExpression(_ expression: String?) -> [String] {
                return expression.map { [$0] } ?? []
            }

            public static func buildLimitedAvailability(_ component: [String]) -> [String] {
                return component
            }

            public static func buildFinalResult(_ component: [String]) -> String {
                return component.joined(separator: "\n")
            }
        }
    }

    extension Markdown.HTML.Render.Builder {

        public static func join(paragraphs: [String]) -> String {
            var result = ""
            result.reserveCapacity(paragraphs.reduce(0) { $0 + $1.utf8.count + 2 })
            for paragraph in paragraphs where !paragraph.isEmpty {
                if !result.isEmpty { result += "\n\n" }
                result += paragraph
            }
            return result
        }

        public static func join(sections lines: [String]) -> String {
            var result = ""
            result.reserveCapacity(lines.reduce(0) { $0 + $1.utf8.count + 2 })
            var endsSection = false

            for line in lines {
                if line.isEmpty {
                    endsSection = true
                } else {
                    if !result.isEmpty { result += endsSection ? "\n\n" : "\n" }
                    result += line
                    endsSection = false
                }
            }

            return result
        }
    }

    extension String {
        @_disfavoredOverload
        public init(@Markdown.HTML.Render.Builder markdown builder: () -> String) {
            self = builder()
        }
        @_disfavoredOverload

        public init(@Markdown.HTML.Render.Builder markdownWithParagraphs builder: () -> [String]) {
            self = Markdown.HTML.Render.Builder.join(paragraphs: builder())
        }
        @_disfavoredOverload

        public init(@Markdown.HTML.Render.Builder markdownSections builder: () -> [String]) {
            self = Markdown.HTML.Render.Builder.join(sections: builder())
        }
    }

    extension Markdown.HTML.Render.Builder: Swift.Sendable {}
    extension Markdown.HTML.Render.Builder: Swift.Equatable {}
    extension Markdown.HTML.Render.Builder: Swift.Hashable {}
#endif
