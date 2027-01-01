#if Ledger
    public import HTML
    public import HTML_Page
    public import IETF_RFC_3339
    public import IETF_RFC_9116

    extension HTML.Page.Ledger.Security {
        public enum Fault: Sendable, Hashable {
            case missing
            case invalid(IETF.RFC.`9116`.File.Error)
            case expired(IETF.RFC.`3339`.DateTime)
            case soon(IETF.RFC.`3339`.DateTime)
            case late(IETF.RFC.`3339`.DateTime)
        }
    }

    extension HTML.Page.Ledger.Security.Fault: CustomStringConvertible {
        public var description: String {
            switch self {
            case .missing:
                "security.txt: not built"

            case .invalid(.expiresMissing):
                "security.txt: no Expires line"

            case .invalid(.expiresRepeated(let line)):
                "security.txt: a second Expires on line \(line)"

            case .invalid(.date(let line)):
                "security.txt: Expires on line \(line) is not a date and time with a zone"

            case .invalid(let error):
                "security.txt: \(error)"

            case .expired(let date):
                "security.txt: expired \(date): set Expires to a date less than a year ahead"

            case .soon(let date):
                "security.txt: expires \(date), less than 30 days away: set Expires to a date less than a year ahead"

            case .late(let date):
                "security.txt: expires \(date), more than a year ahead: RFC 9116 asks for less than a year"
            }
        }
    }
#endif
