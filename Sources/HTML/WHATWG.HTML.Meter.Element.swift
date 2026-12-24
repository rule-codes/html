import WHATWG_HTML

extension WHATWG.HTML.Meter.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .value(self.value)
            .min(self.minimum)
            .max(self.maximum)
            .low(self.low)
            .high(self.high)
            .optimum(self.optimum)
            .form(self.form)
    }
}
