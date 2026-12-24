#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import Renderer
    import Renderer_Document
    import Stream
    import Testing
    import WHATWG_HTML

    private struct Nowhere: Stream.Writer {
        mutating func write(_ bytes: Span<Byte>) async throws(Never) {}
        consuming func finish(_ bytes: Span<Byte>, _ end: Void) async throws(Never) {}
        consuming func close() async {}
    }

    extension Allocations {
        @Test
        func `Chunks of a view hold the view alone`() {
            Self.record("HTML.Chunks.init(_: Content, of: Cardinal, configuration: HTML.Render.Configuration?)", expected: 0) {
                Benchmark.consume(HTML.Chunks(Renderer.Document.Empty()))
            }
        }

        @Test
        func `Chunks of a page hold its head and its body`() {
            let page = HTML.Document { Renderer.Document.Empty() }
            Self.record("HTML.Chunks.init(_: Document, of: Cardinal, configuration: HTML.Render.Configuration?)", expected: 0) {
                Benchmark.consume(HTML.Chunks(page))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Reading chunks allocates their rendering`() {
            let chunks = HTML.Chunks(Renderer.Document.Empty())
            // CEILING: the rendering, its state and the buffer of its bytes.
            Self.record("HTML.Chunks.makeAsyncIterator()", expected: 3) { Benchmark.consume(chunks.makeAsyncIterator()) }
            // CEILING: a new rendering and the frames of the asynchronous calls.
            Self.record("HTML.Chunks.Iterator.next()", expected: 6) {
                do throws(Renderer.Document.Rendering.Failure) { _ = try await chunks.makeAsyncIterator().next() } catch { Issue.record(error) }
            }
            // CEILING: a new rendering and the frames of the asynchronous calls.
            Self.record("HTML.Chunks.Iterator.next(isolation:)", expected: 6) {
                do throws(Renderer.Document.Rendering.Failure) { _ = try await chunks.makeAsyncIterator().next(isolation: nil) } catch { Issue.record(error) }
            }
            // CEILING: a new rendering and the frames of the asynchronous calls.
            Self.record("HTML.Chunks.write(to:)", expected: 6) {
                var writer = Nowhere()
                do throws(Either<Renderer.Document.Rendering.Failure, Never>) { try await chunks.write(to: &writer) } catch { Issue.record(error) }
            }
        }
    }
#endif
