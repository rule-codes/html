#if !hasFeature(Embedded)
    public import Cardinal
    import Renderer
    public import Renderer_Document
    public import Stream
    import WHATWG_HTML
    import _Concurrency

    extension HTML {

        public struct Chunks<Content: HTML.View, Head: HTML.View> {

            let content: Content

            let head: Head?

            let size: Int

            let configuration: HTML.Render.Configuration
        }
    }

    extension HTML.Chunks {

        @_disfavoredOverload
        public init(
            _ view: Content,
            of size: Cardinal = 16_384,
            configuration: HTML.Render.Configuration? = nil
        ) where Head == Never {
            self.init(content: view, head: nil, size: Swift.max(1, Int(clamping: size)), configuration: configuration ?? .current)
        }

        public init<Document: HTML.Document.`Protocol`>(
            _ document: Document,
            of size: Cardinal = 16_384,
            configuration: HTML.Render.Configuration? = nil
        ) where Content == Document.Body, Head == Document.Head {
            self.init(
                content: document.body,
                head: document.head,
                size: Swift.max(1, Int(clamping: size)),
                configuration: configuration ?? .current
            )
        }
    }

    extension HTML.Chunks: Sendable where Content: Sendable, Head: Sendable {}

    extension HTML.Chunks {

        public func write<Writer: Stream.Writer & ~Copyable>(
            to writer: inout Writer
        ) async throws(Either<Renderer.Document.Rendering.Failure, Writer.Failure>) {
            let rendering = Rendering(self)
            while true {
                let chunk: [Byte]?
                do throws(Renderer.Document.Rendering.Failure) { chunk = try await rendering.next() } catch { throw .left(error) }
                guard let chunk else { return }
                do throws(Writer.Failure) { try await writer.write(chunk.span) } catch { throw .right(error) }
            }
        }
    }

    extension HTML.Chunks: Swift.Equatable where Content: Swift.Equatable, Head: Swift.Equatable {}
    extension HTML.Chunks: Swift.Hashable where Content: Swift.Hashable, Head: Swift.Hashable {}
#endif
