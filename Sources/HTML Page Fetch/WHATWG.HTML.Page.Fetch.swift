#if Fetch && WhatwgUrl
    import Byte
    public import HTML_Page
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_9110
    public import WHATWG_HTML

    extension WHATWG.HTML.Page {
        public struct Fetch: Sendable {
            public let client: HTTP.Client

            public init(client: HTTP.Client) {
                self.client = client
            }
        }
    }

    extension WHATWG.HTML.Page.Fetch {
        public func page(at address: IETF.RFC.`3986`.URI) async throws(Error) -> WHATWG.HTML.Page {
            let response: IETF.RFC.`9110`.Message.Response<[Byte]>
            do throws(HTTP.Client.Error) {
                response = try await client.send(IETF.RFC.`9110`.Message.Request(method: .get, target: .resource(address)))
            } catch {
                throw .client(error)
            }
            guard response.status.isSuccessful else { throw .status(response.status.code) }
            return WHATWG.HTML.Page(String(decoding: (response.content ?? []).map(\.bitPattern), as: UTF8.self))
        }
    }
#endif
