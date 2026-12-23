#if Fetch && WhatwgUrl
    public import HTML_Page
    public import HTTP
    public import HTTP_Client
    public import WHATWG_HTML

    extension WHATWG.HTML.Page.Fetch {
        public enum Error: Swift.Error, Sendable, Equatable {
            case client(HTTP.Client.Error)
            case status(Int)
        }
    }

    extension WHATWG.HTML.Page.Fetch.Error: Swift.Hashable {}
#endif
