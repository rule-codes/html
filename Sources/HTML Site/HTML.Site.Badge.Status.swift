#if Site
    import CSS
    public import HTML

    extension HTML.Site.Badge {
        public enum Status: Sendable, Hashable, CaseIterable {
            case waiting
            case approved
            case posted
            case failed
            case late
            case cancelled
            case held
            case task
            case draft
            case hand
        }
    }

    extension HTML.Site.Badge.Status {
        public var `class`: HTML.Class.Name {
            switch self {
            case .waiting: HTML.Site.Class.Badge.waiting
            case .approved: HTML.Site.Class.Badge.approved
            case .posted: HTML.Site.Class.Badge.posted
            case .failed: HTML.Site.Class.Badge.failed
            case .late: HTML.Site.Class.Badge.late
            case .cancelled: HTML.Site.Class.Badge.cancelled
            case .held: HTML.Site.Class.Badge.held
            case .task: HTML.Site.Class.Badge.task
            case .draft: HTML.Site.Class.Badge.draft
            case .hand: HTML.Site.Class.Badge.hand
            }
        }
    }
#endif
