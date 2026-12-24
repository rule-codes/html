#if !hasFeature(Embedded)
    public import Byte
    public import Renderer_Document
    import WHATWG_HTML
    public import _Concurrency

    extension HTML.Chunks: AsyncSequence {

        public typealias Element = [Byte]

        public typealias Failure = Renderer.Document.Rendering.Failure

        public func makeAsyncIterator() -> Iterator {
            Iterator(rendering: Rendering(self))
        }
    }

    extension HTML.Chunks {

        public struct Iterator: AsyncIteratorProtocol {

            let rendering: Rendering
        }
    }

    extension HTML.Chunks.Iterator {

        public func next() async throws(Renderer.Document.Rendering.Failure) -> [Byte]? {
            try await rendering.next()
        }

        public func next(
            isolation actor: isolated (any Actor)?
        ) async throws(Renderer.Document.Rendering.Failure) -> [Byte]? {
            try await rendering.next()
        }
    }
#endif
