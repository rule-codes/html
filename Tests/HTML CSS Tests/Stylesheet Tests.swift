#if CSS
    import HTML_CSS
    import CSS
    import CSS_Theming
    import HTML
    import HTML_Test_Support
    import Standard_Library_Extensions_Test_Support
    import Testing
    import W3C_CSS_Animations
    import W3C_CSS_Cascade
    import W3C_CSS_Color
    import W3C_CSS_Containment
    import W3C_CSS_Display
    import W3C_CSS_Fonts
    import W3C_CSS_Media_Queries
    import W3C_CSS_Positioning
    import W3C_CSS_Pseudo_Classes
    import W3C_CSS_Selectors
    import W3C_CSS_Syntax
    import W3C_CSS_Transforms
    import W3C_CSS_Transitions
    import W3C_CSS_Values

    enum Name: String {
        case row
        case label
    }

    @Suite
    struct `Stylesheet Tests` {

        @Test
        func `a rule takes its declarations from the css chain, in the order written`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex).opacity(0).display(.none) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{display:flex;opacity:0;display:none}")
        }

        @Test(.hang)
        func `the minified form keeps a descendant's space and drops the rest`() {
            let write = W3C.CSS.Stylesheet.Formatter()
            let rule = W3C.CSS.Rule(.type("ul").child(.type("li")).subsequent(.type("li")).descendant(.type("a"))) { $0.opacity(1) }
            #expect(write(rule) == "ul>li~li a{opacity:1}")
            #expect(W3C.CSS.Stylesheet.Formatter.readable(rule) == rule.description)
        }

        @Test
        func `a rule can name several selectors`() {
            let rule = W3C.CSS.Rule(.class(Name.row).hover, .class(Name.row).child(.class(Name.label))) { $0.opacity(1) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row:hover,.row>.label{opacity:1}")
        }

        @Test
        func `a stylesheet keeps its rules in source order, media rules among them`() {
            let sheet = W3C.CSS.Stylesheet {
                W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex) }
                W3C.CSS.Rule.media(.minWidth(.px(761))) {
                    W3C.CSS.Rule(.class(Name.row)) { $0.display(.none) }
                }
                W3C.CSS.Rule(.class(Name.label)) { $0.opacity(0) }
            }
            #expect(W3C.CSS.Stylesheet.Formatter()(sheet) == ".row{display:flex}@media (min-width: 761px){.row{display:none}}.label{opacity:0}")
        }

        @Test
        func `a stylesheet takes rules chosen at run time`() {
            let wide = true
            let sheet = W3C.CSS.Stylesheet {
                if wide {
                    W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex) }
                }
                for name in [Name.row, .label] {
                    W3C.CSS.Rule(.class(name)) { $0.opacity(1) }
                }
            }
            #expect(sheet.rules.count == 3)
        }

        @Test
        func `a declaration under a modifier becomes a rule nested in the rule`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) {
                $0.opacity(0)
                    .hover { $0.opacity(1) }
                    .media(.print) { $0.display(.none) }
            }
            #expect(
                W3C.CSS.Stylesheet.Formatter()(rule)
                    == ".row{opacity:0;&:hover{opacity:1}@media print{display:none}}"
            )
            #expect(
                W3C.CSS.Stylesheet.Formatter.readable(rule)
                    == ".row { opacity: 0;\n  &:hover { opacity: 1; }\n  @media print { display: none; }\n}"
            )
        }

        @Test
        func `a hover under a media query nests the one in the other`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) { $0.media(.print) { $0.hover { $0.opacity(1) } } }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{@media print{&:hover{opacity:1}}}")
        }

        @Test
        func `a dark-mode colour in a rule is one declaration`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) {
                $0.color(CSS.Color(light: .named(.black), dark: .named(.white)))
            }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{color:light-dark(black, white)}")
        }

        @Test
        func `charset, import and namespace move to the top, the rest stay in order`() {
            let sheet = W3C.CSS.Stylesheet {
                W3C.CSS.Rule(.class(Name.row)) { $0.opacity(1) }
                W3C.CSS.Namespace(uri: "http://www.w3.org/2000/svg")
                W3C.CSS.Layer.declaring("base")
                W3C.CSS.Import(url: "a.css")
                W3C.CSS.CharSet.utf8
                W3C.CSS.Rule(.class(Name.label)) { $0.opacity(0) }
            }
            #expect(
                sheet.rules.map { W3C.CSS.Stylesheet.Formatter()($0) } == [
                    "@charset \"UTF-8\";",
                    "@layer base;",
                    "@import url(\"a.css\");",
                    "@namespace url(\"http://www.w3.org/2000/svg\");",
                    ".row{opacity:1}",
                    ".label{opacity:0}",
                ]
            )
        }
    }

    @Suite
    struct `Overload Tests` {

        @Test
        func `a colour by name takes the form that follows dark mode`() throws {
            let html = try String(HTML.Document { tag("p").css.color(.red) })
            #expect(html.contains("color:light-dark("))
        }

        @Test
        func `none stays the property's own none beside the sugar overloads`() {
            let rule = W3C.CSS.Rule(.class(Name.row)) { $0.display(.none).transition(.none) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{display:none;transition:none 0s ease}")
        }

        @Test
        func `position alone is one step, and its sugar still sets the sides`() {
            let alone = W3C.CSS.Rule(.class(Name.row)) { $0.position(.absolute).opacity(0) }
            #expect(W3C.CSS.Stylesheet.Formatter()(alone) == ".row{position:absolute;opacity:0}")
            let sided = W3C.CSS.Rule(.class(Name.row)) { $0.position(.absolute, top: .px(4), right: .px(4), bottom: .px(4), left: .px(4)) }
            #expect(W3C.CSS.Stylesheet.Formatter()(sided) == ".row{position:absolute;top:4px;left:4px;right:4px;bottom:4px}")
        }

        @Test
        func `keyframes are declared with the chain`() {
            let rule = W3C.CSS.Rule.keyframes("fade") {
                W3C.CSS.Rule.keyframe(.from) { $0.opacity(0).transform(.translateY(.px(8))) }
                W3C.CSS.Rule.keyframe(.to) { $0.opacity(1) }
            }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == "@keyframes fade{from{opacity:0;transform:translateY(8px)}to{opacity:1}}")
        }
    }

    @Suite
    struct `Colour Tests` {
        @Test
        func `a colour shortcut is the CSS colour, with the dark-mode forms beside it`() throws {
            let rule = W3C.CSS.Rule(.class(Name.row)) { $0.color(.hex("333333")).backgroundColor(.named(.white)) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{color:#333333;background-color:white}")
        }
    }

    @Suite
    struct `At-Rule Tests` {
        @Test
        func `a stylesheet takes the typed at-rules among its rules, in the order written`() {
            let sheet = W3C.CSS.Stylesheet {
                W3C.CSS.Import(url: "reset.css")
                W3C.CSS.Layer.declaring("base", "components")
                W3C.CSS.FontFace().fontFamily("Inter").fontDisplay(.swap)
                W3C.CSS.Rule(.class(Name.row)) { $0.opacity(1) }
            }
            #expect(
                W3C.CSS.Stylesheet.Formatter()(sheet)
                    == "@import url(\"reset.css\");@layer base, components;@font-face{font-family:\"Inter\";font-display:swap}.row{opacity:1}"
            )
        }

        @Test(.hang)
        func `layer, container, scope and starting-style blocks hold the rules written in them`() {
            let write = W3C.CSS.Stylesheet.Formatter()
            let layer = W3C.CSS.Rule.layer(.base) { W3C.CSS.Rule(.class(Name.row)) { $0.opacity(1) } }
            #expect(write(layer) == "@layer base{.row{opacity:1}}")
            let container = W3C.CSS.Rule.container(.width(.greaterThan(.px(600)))) {
                W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex) }
            }
            #expect(write(container) == "@container (width > 600px){.row{display:flex}}")
            let scope = W3C.CSS.Rule.scope(.root(.class(Name.row))) {
                W3C.CSS.Rule(.class(Name.label)) { $0.opacity(0) }
            }
            #expect(write(scope) == "@scope (.row){.label{opacity:0}}")
            let starting = W3C.CSS.Rule.startingStyle { W3C.CSS.Rule(.class(Name.row)) { $0.opacity(0) } }
            #expect(write(starting) == "@starting-style{.row{opacity:0}}")
        }
    }
#endif
