#if !hasFeature(Embedded)
    import Byte
    import Dictionary_Ordered
    import Ownership
    import Renderer
    import Renderer_Document
    import WHATWG_HTML
    import _Concurrency

    extension HTML.Chunks {

        final class Rendering {

            private let state: Ownership.Mutable<HTML.Context>

            private var content: Renderer.Document.Rendering

            private var head: Head?

            private let margin: [Byte]

            private let isPage: Bool

            private let size: Int

            private var given = 0

            private var isOver = false

            init(_ chunks: HTML.Chunks<Content, Head>) {
                state = Ownership.Mutable(HTML.Context(chunks.configuration))
                margin = chunks.head == nil ? [] : chunks.configuration.indentation + chunks.configuration.indentation
                state.value.currentIndentation = margin
                content = Renderer.Document.Rendering(chunks.content, into: .html(state: state))
                head = chunks.head
                isPage = chunks.head != nil
                size = chunks.size
            }
        }
    }

    extension HTML.Chunks.Rendering {

        private var waiting: Int { state.value.bytes.count - given }

        func next() async throws(Renderer.Document.Rendering.Failure) -> [Byte]? {
            do throws(Renderer.Document.Rendering.Failure) {
                return try await chunk()
            } catch {
                isOver = true
                state.value.bytes.removeAll()
                given = 0
                throw error
            }
        }

        private func chunk() async throws(Renderer.Document.Rendering.Failure) -> [Byte]? {
            var limit = size
            while !isOver {
                if Task.isCancelled { throw .cancelled }
                if head == nil, waiting >= size { return take(size) }
                switch try content.advance(until: { waiting >= limit }) {
                case .enough:
                    limit = waiting + size

                case .awaited:
                    try await start()
                    if waiting > 0 { return take(Swift.min(size, waiting)) }
                    try await content.wait()

                case .end:
                    try await start()
                    if isPage { state.value.writeEnd() }
                    isOver = true
                }
            }
            return waiting > 0 ? take(Swift.min(size, waiting)) : nil
        }

        private func start() async throws(Renderer.Document.Rendering.Failure) {
            guard let view = head else { return }
            let beside = Ownership.Mutable(HTML.Context(beside: state.value))
            beside.value.currentIndentation = margin
            var rendering = Renderer.Document.Rendering(view, into: .html(state: beside))
            while try rendering.advance(until: { Task.isCancelled }) != .end {
                if Task.isCancelled { throw .cancelled }
                try await rendering.wait()
            }
            head = nil
            let body = state.value.bytes
            state.value.adopt(stylesOf: beside.value)
            state.value.bytes = ContiguousArray()
            state.value.writeStart(head: beside.value, margin: margin)
            state.value.write(body: body, margin: margin)
            state.value.sheeted = Int(clamping: state.value.styles.count)
        }

        private func take(_ count: Int) -> [Byte] {
            let chunk = [Byte](state.value.bytes.dropFirst(given).prefix(count))
            given += chunk.count
            state.value.continues = true
            if given == state.value.bytes.count {
                state.value.bytes.removeAll(keepingCapacity: true)
                given = 0
            } else if given > state.value.bytes.count / 2 {
                state.value.bytes.removeFirst(given)
                given = 0
            }
            return chunk
        }
    }
#endif
