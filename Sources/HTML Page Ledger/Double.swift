#if Ledger
    extension Double {
        var whole: String { Int(exactly: rounded()).map { String($0) } ?? String(self) }
    }
#endif
