#if Markdown
    import HTML
    import HTML_CSS
    import Ownership
    import Renderer
    import Renderer_Document

    extension Markdown.HTML.Render.Rendering {

        public struct Frame: Sendable {

            public let prefix: [Action]

            private let rest: [[Action]]

            public init<V: HTML.View>(@HTML.Builder _ content: () -> V) {
                let buffer = Ownership.Mutable<[Action]>([])
                let before = Ownership.Mutable<[[Action]]>([])
                var context = Renderer::Renderer.Document.Context.capturing(into: buffer) { actions in
                    if actions.isEmpty {
                        before.value.append(buffer.value)
                        buffer.value = []
                    } else {
                        buffer.value.append(contentsOf: actions)
                    }
                }
                context.render(content())

                if let first = before.value.first {
                    self.prefix = first
                    self.rest = Array(before.value.dropFirst()) + [buffer.value]
                } else {
                    self.prefix = buffer.value
                    self.rest = []
                }
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Frame {
        public var suffix: [Markdown.HTML.Render.Rendering.Action] { rest.last ?? [] }

        public func applying(children: [Markdown.HTML.Render.Rendering.Action]) -> [Markdown.HTML.Render.Rendering.Action] {
            var result: [Markdown.HTML.Render.Rendering.Action] = []
            result.reserveCapacity(rest.reduce(prefix.count) { $0 &+ children.count &+ $1.count })
            result.append(contentsOf: prefix)
            for segment in rest {
                result.append(contentsOf: children)
                result.append(contentsOf: segment)
            }
            return result
        }

        public func applying(
            children: [Markdown.HTML.Render.Rendering.Action],
            attributes: [Markdown.HTML.Render.Rendering.Action]
        ) -> [Markdown.HTML.Render.Rendering.Action] {
            if attributes.isEmpty { return applying(children: children) }

            var result: [Markdown.HTML.Render.Rendering.Action] = []
            result.reserveCapacity(rest.reduce(prefix.count) { $0 &+ attributes.count &+ children.count &+ $1.count })
            var segment = prefix
            for next in rest {
                Self.append(segment, attributes: attributes, to: &result)
                result.append(contentsOf: children)
                segment = next
            }
            result.append(contentsOf: segment)
            return result
        }

        private static func append(
            _ segment: [Markdown.HTML.Render.Rendering.Action],
            attributes: [Markdown.HTML.Render.Rendering.Action],
            to result: inout [Markdown.HTML.Render.Rendering.Action]
        ) {
            let element = segment.lastIndex { action in
                if case .push(.element) = action { true } else { false }
            }
            if let element {
                result.append(contentsOf: segment[..<element])
                result.append(contentsOf: attributes)
                result.append(contentsOf: segment[element...])
            } else {
                result.append(contentsOf: segment)
                result.append(contentsOf: attributes)
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Frame: Hashable {}
#endif
