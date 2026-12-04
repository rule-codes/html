#if CSS
    public import CSS
    import HTML

    extension HTML.Theme {
        /// The script that makes `HTML.Theme.Choice` buttons work; nothing for a theme without a key.
        ///
        /// Put it at the end of the body.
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
#endif
