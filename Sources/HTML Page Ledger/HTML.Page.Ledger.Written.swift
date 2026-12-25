#if Ledger
    import HTML
    import HTML_Page

    extension HTML.Page.Ledger {
        struct Written: Decodable {
            var page: [String: Entry]?
            var duty: [Duty]?
            var released: [String]?
            var skip: [String: String]?
        }
    }
#endif
