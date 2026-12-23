#if Markdown
    import CSS_HTML_Render
    import CSS_Theming
    import WHATWG_HTML_Render

    extension Markdown.HTML.Render.Configuration.Style {

        public struct Diagnostic: Sendable {
            public var level: @Sendable (_ name: String) -> Markdown.HTML.Render.Diagnostic.Level?

            public init(_ level: @escaping @Sendable (_ name: String) -> Markdown.HTML.Render.Diagnostic.Level?) {
                self.level = level
            }
        }
    }

    extension Markdown.HTML.Render.Configuration.Style.Diagnostic {
        public static var `default`: Self {
            .init { name in
                switch name {
                case "Error": return .error
                case "Expected Failure": return .knownIssue
                case "Failed": return .issue
                case "Runtime Warning": return .runtimeWarning
                case "Warning": return .warning
                default: return nil
                }
            }
        }

        public func adding(_ name: String, _ diagnosticLevel: Markdown.HTML.Render.Diagnostic.Level) -> Self {
            Markdown.HTML.Render.Configuration.Style.Diagnostic { n in
                if n == name { return diagnosticLevel }
                return self.level(n)
            }
        }
    }
#endif
