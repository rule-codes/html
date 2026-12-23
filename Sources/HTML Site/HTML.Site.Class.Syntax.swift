#if Site
    public import HTML

    extension HTML.Site.Class {
        public enum Syntax {}
    }

    extension HTML.Site.Class.Syntax {
        public static let keyword: HTML.Class.Name = "site-syntax-keyword"
        public static let string: HTML.Class.Name = "site-syntax-string"
        public static let number: HTML.Class.Name = "site-syntax-number"
        public static let comment: HTML.Class.Name = "site-syntax-comment"
        public static let declaration: HTML.Class.Name = "site-syntax-declaration"
        public static let type: HTML.Class.Name = "site-syntax-type"
        public static let member: HTML.Class.Name = "site-syntax-member"
    }
#endif
