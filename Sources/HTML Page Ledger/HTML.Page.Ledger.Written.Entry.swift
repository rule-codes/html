#if Ledger
    import Cardinal
    import HTML
    import HTML_Page

    extension HTML.Page.Ledger.Written {
        struct Entry: Decodable {
            var words: UInt
            var ease: Double
            var facts: Bool?
            var plain: [String]?
        }
    }

    extension HTML.Page.Ledger.Written.Entry {
        var entry: HTML.Page.Ledger.Entry {
            HTML.Page.Ledger.Entry(words: Cardinal(words), ease: ease, evidence: facts == true ? .asked(except: plain ?? []) : .unasked)
        }
    }
#endif
