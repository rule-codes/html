#if Ledger
    import HTML
    import HTML_Page

    extension HTML.Page.Ledger.Written {
        struct Claim: Decodable {
            var id: String
            var says: String
        }
    }
#endif
