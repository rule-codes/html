import HTML
import Testing
import WHATWG_HTML

@Suite struct `HTML.Pseudo Tests` {
    @Test func `each named pseudo has its CSS text`() {
        let all: [HTML.Pseudo] = [
            .after,
            .before,
            .firstLine,
            .active,
            .hover,
            .focus,
            .visited,
            .link,
            .checked,
            .disabled,
            .enabled,
            .required,
            .optional,
            .valid,
            .invalid,
            .inRange,
            .outOfRange,
            .readOnly,
            .readWrite,
            .placeholderShown,
            .firstChild,
            .lastChild,
            .onlyChild,
            .firstOfType,
            .lastOfType,
            .onlyOfType,
            .empty,
            .root,
            .target,
            .lang,
        ]
        let text = all.map(\.rawValue).joined(separator: " ")
        #expect(
            text
                == "::after ::before ::first-line :active :hover :focus :visited :link :checked :disabled :enabled :required :optional :valid :invalid :in-range :out-of-range :read-only :read-write :placeholder-shown :first-child :last-child :only-child :first-of-type :last-of-type :only-of-type :empty :root :target :lang"
        )
    }

    @Test func `pseudos join in the order given`() {
        #expect((HTML.Pseudo.hover + .after).rawValue == ":hover::after")
    }

    @Test func `nthLastOfType counts from the end`() {
        #expect(HTML.Pseudo.nthLastOfType("2").rawValue == ":nth-last-of-type(2)")
    }

    @Test func `is takes a selector list`() {
        #expect(HTML.Pseudo.is("a, b").rawValue == ":is(a, b)")
    }

    @Test func `functional pseudos take their argument`() {
        let all: [HTML.Pseudo] = [.nthChild(2), .nthLastChild(1), .nthOfType(3), .not(.disabled), ":not(.hidden)", .init(rawValue: ":x")]
        let text = all.map(\.rawValue).joined(separator: " ")
        #expect(text == ":nth-child(2) :nth-last-child(1) :nth-of-type(3) :not(:disabled) :not(.hidden) :x")
    }

    @Test func `joined pseudos chain in order`() {
        let all: [HTML.Pseudo] = [.hover + .focus + .active, .before + .after, .hover + .before, .nthChild(2) + .hover]
        let text = all.map(\.rawValue).joined(separator: " ")
        #expect(text == ":hover:focus:active ::before::after :hover::before :nth-child(2):hover")
    }
}
