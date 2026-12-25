#if Ledger
    public import Cardinal
    public import HTML
    public import HTML_Page
    public import IETF_RFC_5646

    extension HTML.Page.Ledger {
        public enum Fault: Sendable, Hashable {
            case unlisted
            case unbuilt
            case words(Cardinal, budget: Cardinal)
            case ease(Double, floor: Double)
            case unknown(Wording, duty: String)
            case unsaid(String, duty: String, law: String)
            case unbacked(String)
            case script
            case language(IETF.RFC.`5646`.Tag?)
            case titles(Int)
            case heading(Int, after: Int)
            case link(String)
            case markup(String)
        }
    }

    extension HTML.Page.Ledger.Fault: CustomStringConvertible {
        public var description: String {
            switch self {
            case .unlisted: "no ledger names this page"
            case .unbuilt: "in a ledger but not built"
            case .words(let count, let budget): "\(count) words, over its budget of \(budget)"
            case .ease(let ease, let floor): "reading ease \(Int(ease.rounded())), under its floor of \(Int(floor.rounded()))"
            case .unknown(let wording, let duty): "\(duty) names \(wording), which the ledger does not state"
            case .unsaid(let words, let duty, let law): "\(duty) (\(law)) needs the words: \(words)"
            case .unbacked(let block): "no claim or duty stands behind: \(block)"
            case .script: "runs a script"
            case .language(let language): "<html> has lang \(language?.description ?? "unset or invalid")"
            case .titles(let count): "\(count) h1 headings, not one"
            case .heading(let level, let previous): "heading h\(previous) is followed by h\(level)"
            case .link(let target): "links to \(target), which is not built"
            case .markup(let markup): "markup inside <pre>, write it escaped: \(markup)"
            }
        }
    }
#endif
