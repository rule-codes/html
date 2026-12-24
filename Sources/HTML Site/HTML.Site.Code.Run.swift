#if Site
    import CSS
    public import Highlighting
    public import HTML

    extension HTML.Site.Code {
        struct Run: Sendable {
            let token: Highlighting.Token
        }
    }

    extension HTML.Site.Code.Run: HTML.View {
        var body: some HTML.View {
            if let name = Self.name(token.role) {
                HTML.span { token.text }.class(name)
            } else {
                token.text
            }
        }
    }

    extension HTML.Site.Code.Run {
        static func name(_ role: Highlighting.Role) -> HTML.Class.Name? {
            switch role {
            case .plain: nil
            case .keyword: HTML.Site.Class.Syntax.keyword
            case .string: HTML.Site.Class.Syntax.string
            case .number: HTML.Site.Class.Syntax.number
            case .comment: HTML.Site.Class.Syntax.comment
            case .declarationType, .declarationOther: HTML.Site.Class.Syntax.declaration
            case .projectType, .systemType: HTML.Site.Class.Syntax.type
            case .projectMember, .projectLabel, .systemMember: HTML.Site.Class.Syntax.member
            }
        }
    }
#endif
