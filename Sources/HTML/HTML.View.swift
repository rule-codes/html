import WHATWG_HTML_Render

extension HTML.View {
    public func onclick(_ content: String) -> some HTML.View {
        self.attribute("onclick", content)
    }
}

extension HTML.View {
    @HTML.Builder
    public func `if`<X>(
        `let` value: X?,
        @HTML.Builder _ then: (Self, X) -> some HTML.View
    ) -> some HTML.View {
        if let value {
            then(self, value)
        } else {
            self
        }
    }
}
