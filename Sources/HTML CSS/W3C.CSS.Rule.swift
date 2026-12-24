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
                    declared.filter(\.isContextFree).map(\.declaration),
                    rules: Self.nested(declared.filter { !$0.isContextFree })
                )
            )
        }

        static func nested(_ declared: [HTML.Style.Declared]) -> [W3C.CSS.Rule] {
            struct Context: Hashable {
                let atRule: HTML.Style.Rule.At?
                let selector: HTML.Selector?
                let pseudo: HTML.Pseudo?
            }
            var groups: [(context: Context, declarations: [W3C.CSS.Declaration])] = []
            var indices: [Context: Int] = [:]
            for item in declared {
                let context = Context(atRule: item.atRule, selector: item.selector, pseudo: item.pseudo)
                if let index = indices[context] {
                    groups[index].declarations.append(item.declaration)
                } else {
                    indices[context] = groups.count
                    groups.append((context, [item.declaration]))
                }
            }
            return groups.map { context, declarations in
                let qualified: W3C.CSS.Rule = .qualified(
                    .init(
                        (context.selector.map { String($0) + " " } ?? "") + "&" + (context.pseudo.map { String($0) } ?? ""),
                        declarations
                    )
                )
                guard let atRule = context.atRule else { return qualified }
                let (name, prelude) = Self.head(atRule)
                let isUnqualified = context.selector == nil && context.pseudo == nil
                return .at(.init(name, prelude, isUnqualified ? .declarations(declarations) : .rules([qualified])))
            }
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
            .keyframe(selectors, declarations(HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration))
        }
    }
#endif
