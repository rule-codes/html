#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Approval<Control: HTML.View> {
            public let ready: String?
            public let deadline: String?
            public let control: Control

            public init(ready: String? = nil, deadline: String? = nil, @HTML.Builder control: () -> Control) {
                self.ready = ready
                self.deadline = deadline
                self.control = control()
            }
        }
    }

    extension HTML.Site.Approval: Sendable where Control: Sendable {}

    extension HTML.Site.Approval: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                if let ready {
                    HTML.span { ready }.class(HTML.Site.Class.ready)
                }
                control
                if let deadline {
                    HTML.span { deadline }.class(HTML.Site.Class.deadline)
                }
            }
            .class(HTML.Site.Class.approval)
        }
    }

    extension HTML.Site.Approval: Swift.Equatable where Control: Swift.Equatable {}
    extension HTML.Site.Approval: Swift.Hashable where Control: Swift.Hashable {}
#endif
