#if Site
    public import CSS
    import HTML

    extension HTML.Theme.Variable {
        public enum Syntax {}
    }

    extension HTML.Theme.Variable.Syntax {
        public static let keyword: HTML.Theme.Variable.Color = "syntax-keyword"
        public static let string: HTML.Theme.Variable.Color = "syntax-string"
        public static let number: HTML.Theme.Variable.Color = "syntax-number"
        public static let comment: HTML.Theme.Variable.Color = "syntax-comment"
        public static let declaration: HTML.Theme.Variable.Color = "syntax-declaration"
        public static let type: HTML.Theme.Variable.Color = "syntax-type"
        public static let member: HTML.Theme.Variable.Color = "syntax-member"
    }
#endif
