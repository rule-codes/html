import Byte
public import HTML
import Renderer_Document
import Synchronization
import Testing

extension String {

    public init(
        _ html: some HTML.View,
        configuration: HTML.Render.Configuration? = nil
    ) throws(HTML.Render.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(html, configuration: configuration)
        compare(bytes, with: HTML.Chunks(html, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }

    public init(
        _ document: some HTML.Document.`Protocol`,
        configuration: HTML.Render.Configuration? = nil
    ) throws(HTML.Render.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(document, configuration: configuration)
        compare(bytes, with: HTML.Chunks(document, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }
}

extension String {

    public init(
        _ view: some HTML.View,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let bytes = await ContiguousArray<Byte>(view, configuration: configuration)
        compare(bytes, with: HTML.Chunks(view, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }

    public init(
        _ document: some HTML.Document.`Protocol`,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let bytes = await ContiguousArray<Byte>(document, configuration: configuration)
        compare(bytes, with: HTML.Chunks(document, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }
}

private func compare(
    _ atOnce: ContiguousArray<Byte>,
    with chunks: HTML.Chunks<some HTML.View, some HTML.View>
) {
    // SAFETY: the lock hands the result out of the task, whose closure cannot capture a local variable.
    let outcome = Mutex<Result<[Byte], Renderer.Document.Rendering.Failure>?>(nil)
    // SAFETY: only the task reads the iterator, and it has ended before this function reads the result.
    nonisolated(unsafe) var iterator: any AsyncIteratorProtocol<[Byte], Renderer.Document.Rendering.Failure> =
        chunks.makeAsyncIterator()
    _ = Task.immediate {
        var bytes: [Byte] = []
        do throws(Renderer.Document.Rendering.Failure) {
            while let chunk = try await unsafe iterator.next(isolation: #isolation) { bytes += chunk }
            outcome.withLock { $0 = .success(bytes) }
        } catch {
            outcome.withLock { $0 = .failure(error) }
        }
    }
    switch outcome.withLock({ $0 }) {
    case .success(let bytes):
        #expect(
            String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
                == String(decoding: atOnce.map(\.bitPattern), as: UTF8.self),
            "HTML.Chunks and the rendering at once differ"
        )

    case .failure(let error):
        Issue.record("HTML.Chunks threw \(error)")

    case nil:
        Issue.record("HTML.Chunks waited, so this view has awaited content")
    }
}
