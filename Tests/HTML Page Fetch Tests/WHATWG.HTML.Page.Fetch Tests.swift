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
            func `an address that does not answer with success is refused with its status`() async {
                await #expect(throws: WHATWG.HTML.Page.Fetch.Error.status(404)) {
                    try await WHATWG.HTML.Page.Fetch(client: Self.client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/none"))
                }
            }
        }
    }
#endif
