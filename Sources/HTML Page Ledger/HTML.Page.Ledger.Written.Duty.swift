#if Ledger
    import HTML
    import HTML_Page

    extension HTML.Page.Ledger.Written {
        struct Duty: Decodable {
            var id: String
            var law: String
            var page: String
            var says: [String]
        }
    }

    extension HTML.Page.Ledger.Written.Duty {
        var duty: HTML.Page.Ledger.Duty {
            HTML.Page.Ledger.Duty(id: id, law: law, scope: HTML.Page.Ledger.Duty.Scope(page), says: says.map { HTML.Page.Ledger.Wording($0) })
        }
    }
#endif
