#if Markdown
    import HTML
    import HTML_CSS
    import Ownership
    import Renderer
    import Renderer_Document

    extension Markdown.HTML.Render.Rendering {

        public struct Frame: Sendable {

            public let prefix: [Action]

            public let suffix: [Action]

            public init<V: HTML.View>(@HTML.Builder _ content: () -> V) {
                let buffer = Ownership.Mutable<[Action]>([])
                let split = Ownership.Mutable<Int?>(nil)
                var context = Renderer::Renderer.Document.Context.capturing(into: buffer) { actions in
                    if actions.isEmpty {
                        precondition(split.value == nil, "Frame supports exactly one Placeholder()")
                        split.value = buffer.value.count
                    } else {
                        buffer.value.append(contentsOf: actions)
                    }
                }
                context.render(content())

                guard let splitIndex = split.value else {
                    preconditionFailure("Frame requires exactly one Placeholder()")
                }

                self.prefix = Array(buffer.value[..<splitIndex])
                self.suffix = Array(buffer.value[splitIndex...])
            }
        }
    }

    extension Markdown.HTML.Render.Rendering.Frame {

        public func applying(children: [Markdown.HTML.Render.Rendering.Action]) -> [Markdown.HTML.Render.Rendering.Action] {
            var result: [Markdown.HTML.Render.Rendering.Action] = []
            result.reserveCapacity(prefix.count + children.count + suffix.count)
            result.append(contentsOf: prefix)
            result.append(contentsOf: children)
            result.append(contentsOf: suffix)
            return result
        }

        public func applying(
            children: [Markdown.HTML.Render.Rendering.Action],
            attributes: [Markdown.HTML.Render.Rendering.Action]
        ) -> [Markdown.HTML.Render.Rendering.Action] {
            if attributes.isEmpty { return applying(children: children) }

            let insertIndex =
                prefix.lastIndex { action in
                    if case .push(.element) = action { true } else { false }
                } ?? prefix.endIndex

            var result: [Markdown.HTML.Render.Rendering.Action] = []
            result.reserveCapacity(prefix.count + attributes.count + children.count + suffix.count)
            result.append(contentsOf: prefix[..<insertIndex])
            result.append(contentsOf: attributes)
            result.append(contentsOf: prefix[insertIndex...])
            result.append(contentsOf: children)
            result.append(contentsOf: suffix)
            return result
        }
    }

    extension Markdown.HTML.Render.Rendering.Frame: Hashable {}
#endif
