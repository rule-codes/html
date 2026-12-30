#if CSS
    public import HTML
    import W3C_CSS
    public import W3C_CSS_Animations
    import W3C_CSS_Media_Queries
    public import W3C_CSS_Selectors
    public import W3C_CSS_Syntax

    extension W3C.CSS.Rule {
        public init<Declarations: HTML.Declared>(
            _ selectors: W3C.CSS.Selector...,
            declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) {
            let declared = declarations(HTML.Empty().css).declared
            self = .style(
                .init(
                    .init(selectors),
                    declared.filter { $0.isContextFree }.map { $0.declaration },
                    rules: Self.nested(declared.filter { !$0.isContextFree })
                )
            )
        }

        static func nested(_ declared: [HTML.Style.Declared]) -> [W3C.CSS.Rule] {
            var contexts: [HTML.Style.Rule.Context] = []
            var groups: [HTML.Style.Rule.Context: [W3C.CSS.Declaration]] = [:]
            for item in declared {
                let context = HTML.Style.Rule.Context(atRule: item.atRule, selector: item.selector, pseudo: item.pseudo)
                if groups[context] == nil { contexts.append(context) }
                groups[context, default: []].append(item.declaration)
            }
            return contexts.compactMap { context in
                groups[context].map { Self.rule($0, in: context) }
            }
        }

        private static func rule(_ declarations: [W3C.CSS.Declaration], in context: HTML.Style.Rule.Context) -> W3C.CSS.Rule {
            let qualified: W3C.CSS.Rule = .qualified(
                .init(
                    (context.selector.map { String($0) + " " } ?? "") + "&" + (context.pseudo.map { String($0) } ?? ""),
                    declarations
                )
            )
            guard let atRule = context.enclosing else { return qualified }
            let (name, prelude) = Self.head(atRule)
            let isUnqualified = context.selector == nil && context.pseudo == nil
            return .at(.init(name, prelude, isUnqualified ? .declarations(declarations) : .rules([qualified])))
        }

        static func head(_ atRule: HTML.Style.Rule.At) -> (name: String, prelude: String) {
            if let media = atRule.media { return (W3C.CSS.Media.identifier, media.prelude) }
            let raw = String(atRule)
            let text = raw.drop(while: { $0 == "@" })
            let name = text.prefix(while: { $0 != " " })
            return (String(name), String(text.dropFirst(name.count).drop(while: { $0 == " " })))
        }

        public static func keyframe<Declarations: HTML.Declared>(
            _ selectors: W3C.CSS.Keyframes.KeyframeSelector...,
            declarations: (HTML.CSS<HTML.Empty>) -> Declarations
        ) -> Self {
            .keyframe(selectors, declarations(HTML.Empty().css).declared.filter { $0.isContextFree }.map { $0.declaration })
        }
    }
#endif
