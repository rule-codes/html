#if Site
    public import CSS_HTML_Render
    import HTML

    extension HTML.Theme {
        public struct Switching: Sendable {
            public let theme: HTML.Theme

            public init(_ theme: HTML.Theme) {
                self.theme = theme
            }
        }
    }

    extension HTML.Theme.Switching: HTML.View {
        public var body: some HTML.View {
            if let switching = HTML.Theme.Script.switching(theme) {
                HTML.script { switching }
            }
        }
    }

    extension HTML.Theme.Switching: Swift.Equatable {}
    extension HTML.Theme.Switching: Swift.Hashable {}
#endif
