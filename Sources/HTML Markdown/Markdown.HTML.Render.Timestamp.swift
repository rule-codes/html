#if Markdown
    extension Markdown.HTML.Render {
        public struct Timestamp: HTML.View {
            public let hour: Int
            public let minute: Int
            public let second: Int
            public let duration: Int
            public var speaker: String?
            public var hook: Hook

            public init?(format: String, speaker: String?, hook: Hook = .default) {
                var last: (Substring?, Substring?, Substring?)
                var remaining = Substring(format)
                while !remaining.isEmpty {
                    let part = remaining.prefix { $0 != ":" }
                    if !part.isEmpty { last = (last.1, last.2, part) }
                    remaining = remaining.drop { $0 != ":" }.dropFirst()
                }
                guard let second = last.2.flatMap({ Int($0) }) else { return nil }
                let hour = last.0.flatMap { Int($0) } ?? 0
                let minute = last.1.flatMap { Int($0) } ?? 0
                guard let duration = Self.duration(hour: hour, minute: minute, second: second) else { return nil }
                self.hour = hour
                self.minute = minute
                self.second = second
                self.duration = duration
                self.speaker = speaker
                self.hook = hook
            }
        }
    }

    extension Markdown.HTML.Render.Timestamp {
        private static func duration(hour: Int, minute: Int, second: Int) -> Int? {
            let hours = hour.multipliedReportingOverflow(by: 60 * 60)
            let minutes = minute.multipliedReportingOverflow(by: 60)
            let whole = hours.partialValue.addingReportingOverflow(minutes.partialValue)
            let total = whole.partialValue.addingReportingOverflow(second)
            return hours.overflow || minutes.overflow || whole.overflow || total.overflow ? nil : total.partialValue
        }

        public var id: String {
            "t\(duration)"
        }

        public var anchor: String {
            "#\(id)"
        }

        public func formatted() -> String {
            var formatted = hour > 0 ? "\(hour):" : ""
            formatted.append("\(hour > 0 && minute < 10 ? "0" : "")\(minute):")
            formatted.append("\(second < 10 ? "0" : "")\(second)")
            return formatted
        }

        public var body: some HTML.View {
            WHATWG.HTML.ContentDivision.Element {
                if let speaker {
                    WHATWG.HTML.StrongImportance.Element {
                        HTML.Text(speaker)
                    }
                    .css
                    .color(CSS.Color.gray500)
                    .fontSize(W3C.CSS.FontSize.rem(0.875))
                    .inlineStyle("text-transform", "uppercase")
                    .desktop {
                        $0.lineHeight(1)
                            .position(.relative)
                            .top(W3C.CSS.Top.rem(0.5))
                    }
                }

                let duration = self.duration
                WHATWG.HTML.ContentDivision.Element {
                    WHATWG.HTML.ContentDivision.Element {
                        WHATWG.HTML.Anchor.Element(href: .init(value: anchor)) {
                            HTML.Text(formatted())
                        }
                        .attribute(hook.name, "\(duration)")
                        .css
                        .color(CSS.Color.gray800.withDarkColor(.gray300))
                    }
                    .id(id)
                    .css
                    .fontSize(W3C.CSS.FontSize.small)
                    .textDecoration(W3C.CSS.TextDecoration.none)
                    .inlineStyle("font-variant-numeric", "tabular-nums")
                    .desktop {
                        $0.marginLeft(W3C.CSS.MarginLeft.rem(-4))
                            .lineHeight(3)
                            .position(.absolute)
                            .textAlign(.right)
                            .width(W3C.CSS.Width.rem(3.25))
                    }
                }
            }
            .css
            .mobile {
                $0.display(W3C.CSS.Display.flex)
                    .flexDirection(W3C.CSS.FlexDirection.columnReverse)
                    .rowGap(W3C.CSS.RowGap.length(.rem(0.5)))
            }
        }
    }

    extension Markdown.HTML.Render.Timestamp: Swift.Sendable {}
    extension Markdown.HTML.Render.Timestamp: Swift.Equatable {}
    extension Markdown.HTML.Render.Timestamp: Swift.Hashable {}
#endif
