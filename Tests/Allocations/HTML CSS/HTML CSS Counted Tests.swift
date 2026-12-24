#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML_CSS
    import Testing
    import W3C_CSS_Backgrounds
    import W3C_CSS_Color
    import W3C_CSS_Display
    import W3C_CSS_Media_Queries
    import W3C_CSS_UI
    import W3C_CSS_Values
    import W3C_CSS_Variables

    extension Allocations {
        @Test func `HTML.CSS construction`() {
            let empty = HTML.Empty()
            Self.record("HTML.CSS.init(base:)", expected: 0) {
                Benchmark.consume(HTML.CSS(base: empty))
            }
            Self.record("HTML.View.css", expected: 0) {
                Benchmark.consume(empty.css)
            }
            Self.record("HTML.CSS.body", expected: 0) {
                Benchmark.consume(empty.css.body)
            }
            Self.record("HTML.Style.Builder.buildFinalResult(_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Builder.buildFinalResult(empty))
            }
            Self.record("HTML.Style.Builder.buildBlock(_:)", expected: 1) {
                Benchmark.consume(HTML.Style.Builder.buildBlock(empty, empty))
            }
        }

        @Test func `HTML.CSS inline styles`() {
            let view = HTML.Empty().css
            Self.record("HTML.CSS.inlineStyle(_:)", expected: 1) {
                Benchmark.consume(view.inlineStyle(W3C.CSS.Display.flex))
            }
            Self.record("HTML.CSS.inlineStyle(_:_:)", expected: 3) {
                Benchmark.consume(view.inlineStyle("gap", "16px"))
            }
            Self.record("HTML.View.inlineStyle(_:_:)", expected: 1) {
                Benchmark.consume(HTML.Empty().inlineStyle(W3C.CSS.Display.self, .inherit))
            }
            Self.record("HTML.CSS.important()", expected: 3) {
                Benchmark.consume(view.display(.none).important())
            }
            Self.record("HTML.CSS.set(_:_:)", expected: 10) {
                Benchmark.consume(view.set(W3C.CSS.Variable<W3C.CSS.Length>("side"), .px(52)))
            }
            Self.record("HTML.CSS.webkit(_:)", expected: 5) {
                Benchmark.consume(view.webkit(W3C.CSS.BoxOrient.vertical))
            }
        }

        @Test func `HTML.CSS context modifiers`() {
            let view = HTML.Empty().css
            let styled = view.color(.global(.inherit))
            Self.record("HTML.CSS.media(_:_:)", expected: 1) {
                Benchmark.consume(view.media(.print) { $0.display(.none) })
            }
            Self.record("HTML.CSS.pseudo(_:_:)", expected: 1) {
                Benchmark.consume(view.pseudo(.hover) { $0.display(.none) })
            }
            Self.record("HTML.CSS.selector(_:_:)", expected: 1) {
                Benchmark.consume(view.selector("my-component") { $0.display(.none) })
            }
            Self.record("HTML.CSS.dark(_:)", expected: 10) {
                Benchmark.consume(view.dark { $0.display(.none) })
                Benchmark.consume(styled.dark(.global(.initial)))
            }
            Self.record("HTML.CSS.light(_:)", expected: 10) {
                Benchmark.consume(view.light { $0.display(.none) })
                Benchmark.consume(styled.light(.global(.initial)))
            }
            Self.record("HTML.CSS.hover(_:)", expected: 2) {
                Benchmark.consume(view.hover { $0.display(.none) })
                Benchmark.consume(styled.hover(.global(.initial)))
            }
            Self.record("HTML.CSS.focus(_:)", expected: 2) {
                Benchmark.consume(view.focus { $0.display(.none) })
                Benchmark.consume(styled.focus(.global(.initial)))
            }
            Self.record("HTML.CSS.active(_:)", expected: 2) {
                Benchmark.consume(view.active { $0.display(.none) })
                Benchmark.consume(styled.active(.global(.initial)))
            }
            Self.record("HTML.CSS.print(_:)", expected: 1) {
                Benchmark.consume(view.print { $0.display(.none) })
            }
            Self.record("HTML.CSS.screen(_:)", expected: 1) {
                Benchmark.consume(view.screen { $0.display(.none) })
            }
            Self.record("HTML.CSS.desktop(_:)", expected: 5) {
                Benchmark.consume(view.desktop { $0.display(.none) })
            }
            Self.record("HTML.CSS.mobile(_:)", expected: 5) {
                Benchmark.consume(view.mobile { $0.display(.none) })
            }
            Self.record("HTML.CSS.disabled(_:)", expected: 1) {
                Benchmark.consume(view.disabled { $0.display(.none) })
            }
            Self.record("HTML.CSS.visited(_:)", expected: 1) {
                Benchmark.consume(view.visited { $0.display(.none) })
            }
            Self.record("HTML.CSS.firstChild(_:)", expected: 1) {
                Benchmark.consume(view.firstChild { $0.display(.none) })
            }
            Self.record("HTML.CSS.lastChild(_:)", expected: 1) {
                Benchmark.consume(view.lastChild { $0.display(.none) })
            }
            Self.record("HTML.CSS.checked(_:)", expected: 1) {
                Benchmark.consume(view.checked { $0.display(.none) })
            }
            Self.record("HTML.CSS.placeholderShown(_:)", expected: 1) {
                Benchmark.consume(view.placeholderShown { $0.display(.none) })
            }
            Self.record("HTML.CSS.before(_:)", expected: 1) {
                Benchmark.consume(view.before { $0.display(.none) })
            }
            Self.record("HTML.CSS.after(_:)", expected: 1) {
                Benchmark.consume(view.after { $0.display(.none) })
            }
        }

        @Test func `WHATWG.HTML.Style declarations`() {
            let empty = HTML.Empty()
            let chain = empty.css.display(.none)
            let declaration = W3C.CSS.Display.none.declaration
            let declared = HTML.Style.Declared(declaration)
            Self.record("HTML.Empty.declared", expected: 0) {
                Benchmark.consume(empty.declared)
            }
            Self.record("HTML.Styled.declared", expected: 2) {
                Benchmark.consume(chain.base.declared)
            }
            Self.record("HTML.CSS.declared", expected: 2) {
                Benchmark.consume(chain.declared)
            }
            Self.record("HTML.Style.Declared.init(_:atRule:selector:pseudo:)", expected: 0) {
                Benchmark.consume(HTML.Style.Declared(declaration, pseudo: .hover))
            }
            Self.record("HTML.Style.Declared.isContextFree", expected: 0) {
                Benchmark.consume(declared.isContextFree)
            }
        }

        @Test func `WHATWG.HTML.Style wrappers`() {
            let global = HTML.Style.Global<W3C.CSS.Display>(.inherit)
            let raw = HTML.Style.Raw<W3C.CSS.Display>("flex")
            let named = HTML.Style.Named("gap", "16px")
            Self.record("HTML.Style.Global.init(_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Global<W3C.CSS.Display>(.inherit))
            }
            Self.record("HTML.Style.Global.global(_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Global<W3C.CSS.Display>.global(.initial))
            }
            Self.record("HTML.Style.Global.property", expected: 0) {
                Benchmark.consume(HTML.Style.Global<W3C.CSS.Display>.property)
            }
            Self.record("HTML.Style.Global.description", expected: 0) {
                Benchmark.consume(global.description)
            }
            Self.record("HTML.Style.Raw.init(_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Raw<W3C.CSS.Display>("flex"))
            }
            Self.record("HTML.Style.Raw.global(_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Raw<W3C.CSS.Display>.global(.initial))
            }
            Self.record("HTML.Style.Raw.property", expected: 0) {
                Benchmark.consume(HTML.Style.Raw<W3C.CSS.Display>.property)
            }
            Self.record("HTML.Style.Raw.description", expected: 0) {
                Benchmark.consume(raw.description)
            }
            Self.record("HTML.Style.Named.init(_:_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Named("gap", "16px"))
            }
            Self.record("HTML.Style.Named.global(_:)", expected: 0) {
                Benchmark.consume(HTML.Style.Named.global(.initial))
            }
            Self.record("HTML.Style.Named.property", expected: 0) {
                Benchmark.consume(HTML.Style.Named.property)
            }
            Self.record("HTML.Style.Named.description", expected: 0) {
                Benchmark.consume(named.description)
            }
            Self.record("HTML.Style.Named.declaration", expected: 2) {
                Benchmark.consume(named.declaration)
            }
        }
    }
#endif
