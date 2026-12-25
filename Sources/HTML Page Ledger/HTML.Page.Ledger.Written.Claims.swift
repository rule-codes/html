#if Ledger
    import HTML
    import HTML_Page

    extension HTML.Page.Ledger.Written {
        struct Claims: Decodable {
            var claim: [Claim]
        }
    }
#endif
