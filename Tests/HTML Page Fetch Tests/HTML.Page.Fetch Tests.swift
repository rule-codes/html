#if Fetch
    import Byte
    import HTML
    import HTML_Page
    import HTML_Page_Fetch
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Standard_Library_Extensions_Test_Support
    import Testing
    import WHATWG_HTML

    extension HTML.Page.Fetch {
        @Suite(.hang)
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
                let page = try await HTML.Page.Fetch(client: Self.client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/walks"))
                #expect(page.title == "Walks")
                #expect(page.text == "Ten walks by the sea.")
            }

            @Test
            func `an answer without content is an empty page`() async throws {
                let client = HTTP.Client.answered { _ in Response(status: 204) }
                let page = try await HTML.Page.Fetch(client: client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/e"))
                #expect(page.text.isEmpty)
            }

            @Test
            func `a style sheet's addresses leave out empty and inline ones`() {
                let sheet = #"a{background:url(a.png)}b{background:url("")}c{background:url(data:x)}@import 'b.css';"#
                var response = Response(status: 200, content: sheet.utf8.map { Byte(bitPattern: $0) })
                response.headers.append(.init(name: .contentType, value: .init(unchecked: "text/css")))
                let found = HTML.Page.Fetch.addresses(in: response, at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/s.css"))
                #expect(found.map(\.value) == ["https://example.com/a.png", "https://example.com/b.css"])
            }

            @Test
            func `an address that does not answer with success is refused with its status`() async {
                await #expect(throws: HTML.Page.Fetch.Error.status(404)) {
                    try await HTML.Page.Fetch(client: Self.client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/none"))
                }
            }

            @Test
            func `an address that cannot be reached is refused with the client's error`() async {
                let client = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }
                await #expect(throws: HTML.Page.Fetch.Error.client(.unreachable)) {
                    try await HTML.Page.Fetch(client: client).page(at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/walks"))
                }
            }

            private static func found(_ text: String, type: String, status: IETF.RFC.`9110`.Status = 200, location: String? = nil) -> [String] {
                var response = Response(status: status, content: text.utf8.map { Byte(bitPattern: $0) })
                response.headers.append(.init(name: .contentType, value: .init(unchecked: type)))
                if let location { response.headers.append(.init(name: .location, value: .init(unchecked: location))) }
                return HTML.Page.Fetch.addresses(in: response, at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/a/")).map(\.value)
            }

            @Test
            func `a location is an address of a redirect alone`() {
                #expect(Self.found("", type: "text/plain", status: 302, location: "/b") == ["https://example.com/b"])
                #expect(Self.found("", type: "text/plain", location: "/b").isEmpty)
            }

            @Test
            func `a link that names no other page, or no address of RFC 3986, is left out`() {
                #expect(Self.found("<a href=#top>a</a><a href='/a|b'>b</a><a href=/c>c</a>", type: "text/html") == ["https://example.com/c"])
            }

            @Test
            func `an import is read with url, with quotes, and up to the end of the sheet`() {
                #expect(Self.found("@import url(b.css);", type: "text/css") == ["https://example.com/a/b.css"])
                #expect(Self.found("@import 'b.css", type: "text/css") == ["https://example.com/a/b.css"])
                #expect(Self.found("@import", type: "text/css").isEmpty)
                #expect(Self.found("a{}url(", type: "text/css").isEmpty)
                #expect(Self.found("<p>a</p><script", type: "text/html").isEmpty)
            }

            @Test(arguments: [("url(b)", true), (" url(b)", true), (":URL(b)", true), ("hurl(b)", false), ("Zurl(b)", false), ("9url(b)", false), ("_url(b)", false), ("@importurl(b)", false)])
            func `an address is read where the word url starts`(sheet: String, isRead: Bool) {
                #expect(Self.found(sheet, type: "text/css") == (isRead ? ["https://example.com/a/b"] : []))
            }
        }
    }
#endif
