import Byte
public import HTML
import Renderer_Document
import Synchronization
import Testing

extension String {

    public init(
        _ html: sending some HTML.View,
        configuration: HTML.Render.Configuration? = nil
    ) throws(HTML.Render.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(html, configuration: configuration)
        compare(bytes, with: HTML.Chunks(html, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }

    public init(
        _ document: sending some HTML.Document.`Protocol`,
        configuration: HTML.Render.Configuration? = nil
    ) throws(HTML.Render.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(document, configuration: configuration)
        compare(bytes, with: HTML.Chunks(document, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }
}

extension String {

    public init(
        _ view: sending some HTML.View,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let bytes = await ContiguousArray<Byte>(view, configuration: configuration)
        compare(bytes, with: HTML.Chunks(view, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }

    public init(
        _ document: sending some HTML.Document.`Protocol`,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let bytes = await ContiguousArray<Byte>(document, configuration: configuration)
        compare(bytes, with: HTML.Chunks(document, of: 7, configuration: configuration))
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: UTF8.self)
    }
}

private func compare(
    _ atOnce: ContiguousArray<Byte>,
    with chunks: sending HTML.Chunks<some HTML.View, some HTML.View>
) {
    // SAFETY: the lock hands the result out of the task, whose closure cannot capture a local variable.
    let outcome = Mutex<Result<[Byte], Renderer.Document.Rendering.Failure>?>(nil)
    _ = Task.immediate {
        let iterator = chunks.makeAsyncIterator()
        var bytes: [Byte] = []
        do throws(Renderer.Document.Rendering.Failure) {
            while let chunk = try await iterator.next(isolation: #isolation) { bytes += chunk }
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
