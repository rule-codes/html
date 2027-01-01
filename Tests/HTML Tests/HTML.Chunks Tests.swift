import Byte
import HTML
import HTML_Test_Support
import Renderer_Document
import Standard_Library_Extensions_Test_Support
import Stream
import Testing
import WHATWG_HTML

@Suite(.hang)
struct `HTML.Chunks Tests` {}

private struct Refused: Swift.Error, Equatable {}

private struct Cancelling: HTML.View {
    var body: some HTML.View {
        unsafe withUnsafeCurrentTask { unsafe $0?.cancel() }
        return tag("meta")
    }
}

private struct Slow: Stream.Writer {

    var chunks: [[Byte]] = []

    let room: Int

    mutating func write(_ bytes: Span<Byte>) async throws(Refused) {
        await Task {}.value
        guard chunks.count < room else { throw Refused() }
        chunks.append(bytes.indices.map { bytes[$0] })
    }

    consuming func finish(_ bytes: Span<Byte>, _ end: Void) async throws(Refused) {}

    consuming func close() async {}
}

private func text(_ bytes: some Swift.Sequence<Byte>) -> String {
    String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
}

private func atOnce(_ view: some HTML.View, _ configuration: HTML.Render.Configuration = .default) -> String {
    text([Byte](view, configuration: configuration))
}

private func atOnce(_ page: some HTML.Document.`Protocol`, _ configuration: HTML.Render.Configuration = .default) -> String {
    text([Byte](page, configuration: configuration))
}

private func next(_ chunks: HTML.Chunks<some HTML.View, some HTML.View>.Iterator) async throws -> String? {
    guard let chunk = try await chunks.next() else { return nil }
    return text(chunk)
}

private func text(_ chunks: HTML.Chunks<some HTML.View, some HTML.View>) async throws -> String {
    var bytes: [Byte] = []
    for try await chunk in chunks { bytes += chunk }
    return text(bytes)
}

private func numbers(_ values: Int..., then failure: Refused? = nil) -> AsyncThrowingStream<Int, any Swift.Error> {
    AsyncThrowingStream { continuation in
        for value in values { continuation.yield(value) }
        continuation.finish(throwing: failure)
    }
}

private func red(_ name: String) -> some HTML.View {
    tag("p") { name }.inline(style: "color", "red")
}

extension `HTML.Chunks Tests` {
    @Test func `every chunk but the last has the size asked for`() async throws {
        let view = tag("p") { String(repeating: "a", count: 25) }
        var sizes: [Int] = []
        for try await chunk in HTML.Chunks(view, of: 10) { sizes.append(chunk.count) }
        #expect(sizes == [10, 10, 10, 2])
    }

    @Test func `a slow writer gets every chunk in order`() async throws {
        let view = HTML.ForEach(Array(1...50), id: \.self) { number in tag("li") { "\(number)" } }
        var writer = Slow(room: .max)
        try await HTML.Chunks(view, of: 64).write(to: &writer)
        #expect(writer.chunks.dropLast().allSatisfy { $0.count == 64 })
        #expect(text(writer.chunks.joined()) == atOnce(view))
    }

    @Test func `the error of a writer reaches the caller as its own type`() async {
        var writer = Slow(room: 2)
        do throws(Either<Renderer.Document.Rendering.Failure, Refused>) {
            try await HTML.Chunks(tag("p") { "abcdefgh" }, of: 4).write(to: &writer)
            Issue.record("the writer refused no chunk")
        } catch {
            #expect(error.right == Refused())
        }
        #expect(writer.chunks.count == 2)
    }

    @Test func `the bytes before awaited content leave before it is awaited`() async throws {
        let (content, arrival) = AsyncStream.makeStream(of: String.self)
        let view = tag("main") {
            tag("h1") { "Title" }
            HTML.Awaited {
                let name = await content.first { _ in true } ?? "none"
                return tag("p") { name }
            }
            "after"
        }
        let chunks = HTML.Chunks(view).makeAsyncIterator()
        #expect(try await next(chunks) == "<main><h1>Title</h1>")
        arrival.yield("content")
        #expect(try await next(chunks) == "<p>content</p>after</main>")
        #expect(try await chunks.next() == nil)
    }

    @Test func `each element of a sequence leaves before the next is awaited`() async throws {
        let (elements, arrivals) = AsyncStream.makeStream(of: Int.self)
        let view = tag("ul") { HTML.Arriving(elements) { number in tag("li") { "\(number)" } } }
        let chunks = HTML.Chunks(view).makeAsyncIterator()
        #expect(try await next(chunks) == "<ul>")
        for number in 1...3 {
            arrivals.yield(number)
            #expect(try await next(chunks) == "<li>\(number)</li>")
        }
        arrivals.finish()
        #expect(try await next(chunks) == "</ul>")
        #expect(try await chunks.next() == nil)
    }

    @Test func `the one intended difference is that a rendering at once writes the placeholder of awaited content and chunks write the content`() async throws {
        let view = tag("p") { HTML.Awaited(content: { "content" }, placeholder: { "soon" }) }
        #expect(atOnce(view) == "<p>soon</p>")
        #expect(try await text(HTML.Chunks(view, of: 7)) == "<p>content</p>")
    }

    @Test func `chunks can be read twice`() async throws {
        let chunks = HTML.Chunks(tag("p") { HTML.Awaited { "content" } }, of: 3)
        #expect(try await text(chunks) == "<p>content</p>")
        #expect(try await text(chunks) == "<p>content</p>")
    }
}

extension `HTML.Chunks Tests` {
    @Test func `the head of a page leaves with its styles while the body is awaited`() async throws {
        let (content, arrival) = AsyncStream.makeStream(of: String.self)
        let awaited = HTML.Awaited {
            let name = await content.first { _ in true } ?? "none"
            return HTML.Group {
                red(name)
                tag("p") { "blue" }.inline(style: "color", "blue")
                tag("p") { "blue again" }.inline(style: "color", "blue")
            }
        }
        let page = HTML.Document {
            red("first")
            awaited
        } head: {
            tag("title") { "Page" }
        }
        let chunks = HTML.Chunks(page).makeAsyncIterator()
        #expect(
            try await next(chunks)
                == "<!doctype html><html><head><title>Page</title><style>.color-0{color:red}</style></head><body><p class=\"color-0\">first</p>"
        )
        arrival.yield("second")
        #expect(
            try await next(chunks)
                == "<p class=\"color-0\">second</p><style>.color-1{color:blue}</style><p class=\"color-1\">blue</p><p class=\"color-1\">blue again</p></body></html>"
        )
        #expect(try await chunks.next() == nil)
    }

    @Test func `a page whose head is awaited has the bytes of the same page without waiting`() async throws {
        let awaited = HTML.Document {
            red("body")
        } head: {
            HTML.Awaited { tag("title") { "Page" }.inline(style: "color", "blue") }
        }
        let plain = HTML.Document {
            red("body")
        } head: {
            tag("title") { "Page" }.inline(style: "color", "blue")
        }
        #expect(try await text(HTML.Chunks(awaited)) == atOnce(plain))
    }

    @Test(arguments: [1, 2, 3, 7, 64, 16_384], [HTML.Render.Configuration.default, .pretty, .email])
    func `a view without awaited content has the bytes of the rendering at once`(
        size: Int,
        configuration: HTML.Render.Configuration
    ) async throws {
        let view = HTML.Group {
            tag("ul") {
                HTML.ForEach(Array(1...12), id: \.self) { number in
                    tag("li") { "é & <\(number)> 🧭" }.attribute("title", "\"\(number)\" 'é'")
                }
            }
            tag("pre") { "a\n  b" }
            tag("br")
            [red("one"), red("two")]
            HTML.Raw("<hr>")
            HTML.Text?.none
        }
        let page = HTML.Document {
            view
        } head: {
            tag("title") { "Page & page" }
        }
        let size = Cardinal(UInt(size))
        #expect(try await text(HTML.Chunks(view, of: size, configuration: configuration)) == atOnce(view, configuration))
        #expect(try await text(HTML.Chunks(page, of: size, configuration: configuration)) == atOnce(page, configuration))
    }

    @Test func `awaited content has the bytes of the same content at once`() async throws {
        let rows = tag("table") { HTML.ForEach([1, 2], id: \.self) { row in tag("tr") { tag("td") { "\(row)" } } } }
        let awaited = tag("table") {
            HTML.ForEach([1, 2], id: \.self) { row in tag("tr") { HTML.Awaited { tag("td") { "\(row)" } } } }
        }
        #expect(
            try await text(HTML.Chunks(awaited, of: 5, configuration: .pretty)) == atOnce(rows, .pretty)
        )
    }
}

extension `HTML.Chunks Tests` {
    @Test func `an edge inside a character and inside an escape loses no byte`() async throws {
        let view = tag("p") { "é&" }
        var chunks: [[Byte]] = []
        for try await chunk in HTML.Chunks(view, of: 4) { chunks.append(chunk) }
        #expect(chunks[0] == [Byte](utf8: "<p>") + [Byte(bitPattern: 0xC3)])
        #expect(chunks[1] == [Byte(bitPattern: 0xA9)] + [Byte](utf8: "&am"))
        #expect(text(chunks.joined()) == "<p>é&amp;</p>")
    }

    @Test func `a sequence that throws half-way gives what came before and then its error`() async throws {
        let view = tag("ul") { HTML.Arriving(numbers(1, 2, then: Refused())) { number in tag("li") { "\(number)" } } }
        let chunks = HTML.Chunks(view).makeAsyncIterator()
        var given = ""
        var thrown: (any Swift.Error)?
        do throws(Renderer.Document.Rendering.Failure) {
            while let chunk = try await chunks.next() { given += text(chunk) }
        } catch {
            if case .content(let error) = error { thrown = error }
        }
        #expect(given == "<ul><li>1</li><li>2</li>")
        #expect(thrown as? Refused == Refused())
        #expect(try await chunks.next() == nil)
    }

    @Test func `a cancelled task gets no further chunk`() async {
        let task = Task { () -> (chunks: Int, cancelled: Bool) in
            var count = 0
            do throws(Renderer.Document.Rendering.Failure) {
                for try await _ in HTML.Chunks(tag("p") { String(repeating: "a", count: 100) }, of: 10) {
                    count += 1
                    if count == 3 { unsafe withUnsafeCurrentTask { unsafe $0?.cancel() } }
                }
            } catch {
                if case .cancelled = error { return (count, true) }
            }
            return (count, false)
        }
        let result = await task.value
        #expect(result.chunks == 3)
        #expect(result.cancelled)
    }

    @Test func `a rendering that failed gives nothing more`() async throws {
        let view = tag("ul") { HTML.Arriving(numbers(1, then: Refused())) { number in tag("li") { "\(number)" } } }
        let chunks = HTML.Chunks(view, of: 5).makeAsyncIterator()
        var failed = false
        while !failed {
            do { _ = try await chunks.next() } catch { failed = true }
        }
        #expect(try await chunks.next() == nil)
    }

    @Test func `a style that arrives late takes no name of the head's`() async throws {
        let page = HTML.Document {
            HTML.Arriving(numbers(1)) { _ in tag("p").inline(style: "color", "blue") }
        } head: {
            tag("meta").inline(style: "color", "red")
        }
        let html = try await text(HTML.Chunks(page, of: 5))
        #expect(html.contains("color-0{color:red}"))
        #expect(html.contains("color-1{color:blue}"))
    }

    @Test func `a cancelled rendering gives none of the bytes it still held`() async throws {
        let task = Task { () async throws -> Bool in
            let chunks = HTML.Chunks(tag("p") { String(repeating: "a", count: 100) }, of: 10).makeAsyncIterator()
            _ = try await chunks.next()
            unsafe withUnsafeCurrentTask { unsafe $0?.cancel() }
            var failed = false
            do { _ = try await chunks.next() } catch { failed = true }
            let rest = try await chunks.next()
            return failed && rest == nil
        }
        #expect(try await task.value)
    }

    @Test func `a readable style that arrives late ends on a line of its own`() async throws {
        let view = tag("ul") { HTML.Arriving(numbers(1)) { _ in tag("li").inline(style: "color", "red") } }
        let html = try await text(HTML.Chunks(HTML.Document { view }, of: 5, configuration: .pretty))
        #expect(html.contains("}\n</style>"))
        #expect(!html.contains("}</style>"))
    }

    @Test func `writing reports the cancellation of the rendering`() async {
        let task = Task { () -> Bool in
            var writer = Slow(room: .max)
            do throws(Either<Renderer.Document.Rendering.Failure, Refused>) {
                try await HTML.Chunks(tag("div") { Cancelling() }, of: 10).write(to: &writer)
                return false
            } catch {
                if case .left(.cancelled) = error { return writer.chunks.isEmpty }
                return false
            }
        }
        #expect(await task.value)
    }

    @Test func `cancellation in the head of a page ends the page`() async {
        let task = Task { () -> Bool in
            let page = HTML.Document {
                tag("p") { "x" }
            } head: {
                Cancelling()
            }
            do throws(Renderer.Document.Rendering.Failure) {
                _ = try await HTML.Chunks(page).makeAsyncIterator().next()
                return false
            } catch {
                if case .cancelled = error { return true }
                return false
            }
        }
        #expect(await task.value)
    }

    @Test func `cancellation ends content that is being awaited`() async {
        let (elements, arrivals) = AsyncStream.makeStream(of: Int.self)
        let (reached, waiting) = AsyncStream.makeStream(of: Void.self)
        let task = Task { () -> Bool in
            let chunks = HTML.Chunks(tag("ul") { HTML.Arriving(elements) { number in tag("li") { "\(number)" } } }).makeAsyncIterator()
            do throws(Renderer.Document.Rendering.Failure) {
                _ = try await chunks.next()
                waiting.yield()
                _ = try await chunks.next()
                return false
            } catch {
                if case .cancelled = error { return true }
                return false
            }
        }
        for await _ in reached { break }
        task.cancel()
        #expect(await task.value)
        arrivals.finish()
    }

    @Test func `a view that writes nothing gives no chunk`() async throws {
        #expect(try await HTML.Chunks(HTML.Empty()).makeAsyncIterator().next() == nil)
    }

    @Test func `a size of zero gives chunks of one byte`() async throws {
        var count = 0
        for try await chunk in HTML.Chunks(tag("p"), of: 0) { count += chunk.count == 1 ? 1 : 0 }
        #expect(count == 7)
    }
}
