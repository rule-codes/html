#if Site
    public import HTML

    extension HTML.Site.Class {
        public enum Badge {}
    }

    extension HTML.Site.Class.Badge {
        public static let waiting: HTML.Class.Name = "site-is-waiting"
        public static let approved: HTML.Class.Name = "site-is-approved"
        public static let posted: HTML.Class.Name = "site-is-posted"
        public static let failed: HTML.Class.Name = "site-is-failed"
        public static let late: HTML.Class.Name = "site-is-late"
        public static let cancelled: HTML.Class.Name = "site-is-cancelled"
        public static let held: HTML.Class.Name = "site-is-held"
        public static let task: HTML.Class.Name = "site-is-task"
        public static let draft: HTML.Class.Name = "site-is-draft"
        public static let hand: HTML.Class.Name = "site-is-hand"
    }
#endif
