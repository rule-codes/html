#if Ledger
    import HTML
    import HTML_Page

    extension HTML.Page.Ledger.Style {
        struct Declaration {
            let name: String
            let value: String

            init?(_ text: String) {
                guard let colon = text.firstIndex(of: ":") else { return nil }
                name = String(text[..<colon]).tidied
                value = String(text[text.index(after: colon)...]).tidied
            }
        }
    }
#endif
