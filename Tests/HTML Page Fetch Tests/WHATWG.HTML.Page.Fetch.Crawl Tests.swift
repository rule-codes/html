#if Fetch && WhatwgUrl
    import Byte
    import HTML_Page
    import HTML_Page_Fetch
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import WHATWG_HTML

    extension WHATWG.HTML.Page.Fetch.Crawl {
        @Suite(.timeLimit(.minutes(1)))
        struct Unit {
            typealias Response = IETF.RFC.`9110`.Message.Response<[Byte]>

            static let site: [String: (type: String, body: String)] = [
                "https://example.com/": (
                    "text/html; charset=UTF-8",
                    #"""
                    <html><head><link rel="stylesheet" href="/style.css"><style>.hero{background:url('/hero.jpg')}</style></head>
                    <body><a href="/walks/#top">Walks</a><a href="https://elsewhere.example/">Away</a>
                    <img src="/a.jpg" srcset="/a-300x200.jpg 300w, /a-1024x683.jpg 1024w"></body></html>
                    """#
                ),
                "https://example.com/style.css": ("text/css", #"@import "/fonts.css"; body { background: url(/paper.png); }"#),
                "https://example.com/fonts.css": ("text/css", #"@font-face { src: url("/font.woff2") format("woff2"); }"#),
                "https://example.com/walks/": ("text/html", #"<a href="/">Home</a><a href="/old">Old</a>"#),
            ]

            final class Sent: Sendable {
                let addresses = Mutex<[String]>([])
            }

            static func client(_ sent: Sent) -> HTTP.Client {
                HTTP.Client.answered { request in
                    guard case .resource(let uri) = request.target else { return Response(status: 400) }
                    sent.addresses.withLock { $0.append(uri.value) }
                    if uri.value == "https://example.com/old" {
                        return Response(status: 301, headers: .init([.init(name: .location, value: .init(unchecked: "/walks/"))]))
                    }
                    guard let page = site[uri.value] else { return Response(status: 404) }
                    return Response(
                        status: 200,
                        headers: .init([.init(name: .contentType, value: .init(unchecked: page.type))]),
                        content: page.body.utf8.map { Byte(bitPattern: $0) }
                    )
                }
            }

            @Test
            func `a crawl fetches each address the site names once, in the order found, and keeps to what it admits`() async {
                let sent = Sent()
                let crawl = await WHATWG.HTML.Page.Fetch(client: Self.client(sent)).crawl(
                    from: [IETF.RFC.`3986`.URI(unchecked: "https://example.com/")],
                    admitting: { $0.value.hasPrefix("https://example.com/") }
                )
                #expect(
                    sent.addresses.withLock { $0 } == [
                        "https://example.com/",
                        "https://example.com/style.css",
                        "https://example.com/walks/",
                        "https://example.com/a.jpg",
                        "https://example.com/a-300x200.jpg",
                        "https://example.com/a-1024x683.jpg",
                        "https://example.com/hero.jpg",
                        "https://example.com/fonts.css",
                        "https://example.com/paper.png",
                        "https://example.com/old",
                        "https://example.com/font.woff2",
                    ]
                )
                #expect(crawl.refused.map(\.value) == ["https://elsewhere.example/"])
                #expect(crawl.fetched.count == 11)
                #expect(crawl.failed.isEmpty)
            }

            @Test
            func `a page's scripts and names that end in url name no address`() {
                let page = #"""
                    <html><head><script>new Worker(URL.createObjectURL(r)); var b = "url(/script.png)";</script>
                    <style>p{background:url(/kept.png)}</style></head><body style="x:Url(/inline.png)"></body></html>
                    """#
                let response = Response(
                    status: 200,
                    headers: .init([.init(name: .contentType, value: .init(unchecked: "text/html"))]),
                    content: page.utf8.map { Byte(bitPattern: $0) }
                )
                let found = WHATWG.HTML.Page.Fetch.addresses(in: response, at: IETF.RFC.`3986`.URI(unchecked: "https://example.com/a/"))
                #expect(found.map(\.value) == ["https://example.com/kept.png", "https://example.com/inline.png"])
            }
        }
    }
#endif
