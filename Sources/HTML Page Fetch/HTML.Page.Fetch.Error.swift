#if Fetch && WhatwgUrl
    public import HTML
    public import HTML_Page
    public import HTTP
    public import HTTP_Client
    import WHATWG_HTML

    extension HTML.Page.Fetch {
        public enum Error: Swift.Error, Sendable, Equatable {
            case client(HTTP.Client.Error)
            case status(Int)
        }
    }

    extension HTML.Page.Fetch.Error: Swift.Hashable {}
#endif
