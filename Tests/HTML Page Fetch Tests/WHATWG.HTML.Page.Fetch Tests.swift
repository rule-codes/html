#if Fetch && WhatwgUrl
    import Byte
    import HTML_Page
    import HTML_Page_Fetch
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import WHATWG_HTML

    extension WHATWG.HTML.Page.Fetch {
        @Suite(.timeLimit(.minutes(1)))
        struct Unit {
            typealias Response = IETF.RFC.`9110`.Message.Response<[Byte]>

            static let pages = [
                "https://example.com/walks": #"<html><head><title>Walks</title></head><body><p>Ten <b>walks</b> by the sea.</p></body></html>"#
            ]

            static let client = HTTP.Client.answered { request in
                guard case .resource(let uri) = request.target, let page = pages[uri.value] else { return Response(status: 404) }
                return Response(status: 200, content: page.utf8.map { Byte(bitPattern: $0) })
            }

            @Test
            func `a page is read from its address`() async throws {
                let page = try await WHATWG.HTML.Page.Fetch(client: Self.client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/walks"))
                #expect(page.title == "Walks")
                #expect(page.text == "Ten walks by the sea.")
            }

            @Test
            func `an answer without content is an empty page`() async throws {
                let client = HTTP.Client.answered { _ in Response(status: 204) }
                let page = try await WHATWG.HTML.Page.Fetch(client: client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/e"))
                #expect(page.text.isEmpty)
            }

            @Test
            func `a style sheet's addresses leave out empty and inline ones`() {
                let sheet = #"a{background:url(a.png)}b{background:url("")}c{background:url(data:x)}@import 'b.css';"#
                var response = Response(status: 200, content: sheet.utf8.map { Byte(bitPattern: $0) })
                response.headers.append(.init(name: .contentType, value: .init(unchecked: "text/css")))
                let found = WHATWG.HTML.Page.Fetch.addresses(in: response, at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/s.css"))
                #expect(found.map(\.value) == ["https://example.com/a.png", "https://example.com/b.css"])
            }

            @Test
            func `an address that does not answer with success is refused with its status`() async {
                await #expect(throws: WHATWG.HTML.Page.Fetch.Error.status(404)) {
                    try await WHATWG.HTML.Page.Fetch(client: Self.client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/none"))
                }
            }
        }
    }
#endif
