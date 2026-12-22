#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTML_Page
    import HTML_Page_Fetch
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import WHATWG_HTML

    extension Allocations {
        @Test
        func `a page that cannot be fetched`() throws {
            let fetch = WHATWG.HTML.Page.Fetch(client: HTTP.Client(send: { _ throws(HTTP.Client.Error) in throw .unreachable }))
            let address = try IETF.RFC.`3986`.URI("https://example.com/")
            // CEILING: the request it sends and the client's own call.
            Self.record("WHATWG.HTML.Page.Fetch.page(at:)", expected: 2) {
                do throws(WHATWG.HTML.Page.Fetch.Error) {
                    Benchmark.consume(try await fetch.page(at: address))
                } catch {}
            }
            // CEILING: the addresses it has seen and still has to visit, and the list it answers.
            Self.record("WHATWG.HTML.Page.Fetch.crawl(from:admitting:visiting:)", expected: 4) {
                Benchmark.consume(await fetch.crawl(from: [address], admitting: { _ in true }))
            }
        }
    }
#endif
