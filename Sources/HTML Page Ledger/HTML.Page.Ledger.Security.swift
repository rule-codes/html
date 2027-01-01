#if Ledger
    public import HTML
    public import HTML_Page
    import IETF_RFC_3339
    import IETF_RFC_9116
    import Time

    extension HTML.Page.Ledger {
        public enum Security {}
    }

    extension HTML.Page.Ledger.Security {
        static func fault(_ text: String?, at now: Time.Instant) -> Fault? {
            guard let text else { return .missing }
            let expires: IETF.RFC.`3339`.DateTime
            do throws(IETF.RFC.`9116`.File.Error) {
                expires = try IETF.RFC.`9116`.File(text).expires
            } catch {
                return .invalid(error)
            }
            let left = Time.Instant(expires) - now
            if left <= .zero { return .expired(expires) }
            if left < .seconds(30 * 86_400) { return .soon(expires) }
            if left > .seconds(366 * 86_400) { return .late(expires) }
            return nil
        }
    }
#endif
